import fs from 'fs';
import path from 'path';
import yaml from 'yaml';

// Helper to convert String to PascalCase for Proto message naming
function toPascalCase(str) {
  if (!str) return 'EmptyMessage';
  return str
    .replace(/[-_]+/g, ' ')
    .replace(/[^\w\s]/g, '')
    .replace(/\w\S*/g, (txt) => txt.charAt(0).toUpperCase() + txt.substr(1).toLowerCase())
    .replace(/\s+/g, '');
}

// Map ELVT core types and EAMV custom entity types to Proto3 types
function mapPropertyType(prop) {
  const rawType = prop.type || 'ELVT1007';
  const type = rawType.toUpperCase();
  
  if (/^EAMV\d+$/i.test(type)) {
    return prop.repeated ? `repeated ${type}` : type;
  }
  
  switch (type) {
    case 'ELVT1007': // String
    case 'STRING':
      return prop.repeated ? 'repeated string' : 'string';
    case 'ELVT1006': // Integer
    case 'INT':
    case 'INTEGER':
    case 'INT64':
      return prop.repeated ? 'repeated int64' : 'int64';
    case 'ELVT1022':
    case 'INT32':
      return prop.repeated ? 'repeated int32' : 'int32';
    case 'ELVT1023':
    case 'UINT32':
      return prop.repeated ? 'repeated uint32' : 'uint32';
    case 'ELVT1024':
    case 'UINT64':
      return prop.repeated ? 'repeated uint64' : 'uint64';
    case 'ELVT1025':
    case 'SINT32':
      return prop.repeated ? 'repeated sint32' : 'sint32';
    case 'ELVT1026':
    case 'SINT64':
      return prop.repeated ? 'repeated sint64' : 'sint64';
    case 'ELVT1027':
    case 'FIXED32':
      return prop.repeated ? 'repeated fixed32' : 'fixed32';
    case 'ELVT1028':
    case 'FIXED64':
      return prop.repeated ? 'repeated fixed64' : 'fixed64';
    case 'ELVT1029':
    case 'SFIXED32':
      return prop.repeated ? 'repeated sfixed32' : 'sfixed32';
    case 'ELVT1030':
    case 'SFIXED64':
      return prop.repeated ? 'repeated sfixed64' : 'sfixed64';
    case 'ELVT1031':
    case 'TIMESTAMP':
      return prop.repeated ? 'repeated google.protobuf.Timestamp' : 'google.protobuf.Timestamp';
    case 'ELVT1032':
    case 'DURATION':
      return prop.repeated ? 'repeated google.protobuf.Duration' : 'google.protobuf.Duration';
    case 'ELVT1033':
    case 'EMPTY':
      return prop.repeated ? 'repeated google.protobuf.Empty' : 'google.protobuf.Empty';
    case 'ELVT1034':
    case 'STRUCT':
      return prop.repeated ? 'repeated google.protobuf.Struct' : 'google.protobuf.Struct';
    case 'ELVT1035':
    case 'ANY':
      return prop.repeated ? 'repeated google.protobuf.Any' : 'google.protobuf.Any';
    case 'ELVT1036':
    case 'FIELDMASK':
      return prop.repeated ? 'repeated google.protobuf.FieldMask' : 'google.protobuf.FieldMask';
    case 'ELVT1018':
      return prop.repeated ? 'repeated google.protobuf.ListValue' : 'google.protobuf.ListValue';
    case 'ELVT1002': // Boolean
    case 'BOOL':
    case 'BOOLEAN':
      return prop.repeated ? 'repeated bool' : 'bool';
    case 'ELVT1004': // Double
    case 'DOUBLE':
      return prop.repeated ? 'repeated double' : 'double';
    case 'ELVT1005': // Float
    case 'FLOAT':
      return prop.repeated ? 'repeated float' : 'float';
    case 'ELVT1008': // Bytes
    case 'BYTES':
      return prop.repeated ? 'repeated bytes' : 'bytes';
    default:
      // Check if it looks like a variable/entity type code
      const isTypeCode = /^[A-Z]{4}\d+$/i.test(rawType);
      const mappedType = isTypeCode ? rawType.toUpperCase() : toPascalCase(rawType);
      return prop.repeated ? `repeated ${mappedType}` : mappedType;
  }
}

// Find all files matching a pattern recursively
function findFiles(dir, filename) {
  let results = [];
  const list = fs.readdirSync(dir);
  for (const file of list) {
    const filePath = path.join(dir, file);
    const stat = fs.statSync(filePath);
    if (stat && stat.isDirectory()) {
      results = results.concat(findFiles(filePath, filename));
    } else if (file === filename) {
      results.push(filePath);
    }
  }
  return results;
}

// Command line arguments parsing
const args = process.argv.slice(2);
const contractsRoot = args[args.indexOf('--contracts-root') + 1] || '.';
const systemContractsRoot = args[args.indexOf('--system-contracts-root') + 1] || '../eapp-system-contracts';
const goModulePrefix = process.env.GO_DOMAIN_MODULE_PREFIX || 'github.com/50gramx/eapp-golang-domain';

console.log(`Starting YAML to Proto compilation.`);
console.log(`Contracts Root: ${contractsRoot}`);
console.log(`System Contracts Root: ${systemContractsRoot}`);

const meshVarFiles = findFiles(path.join(contractsRoot, 'src/main/contracts'), 'ethosapp_mesh_variables.yaml');
const meshCapFiles = findFiles(path.join(contractsRoot, 'src/main/contracts'), 'ethosapp_mesh_capabilities.yaml');

// 1. Parse all variables across apps
const variablesByCode = {};

for (const varFile of meshVarFiles) {
  try {
    const content = fs.readFileSync(varFile, 'utf8');
    const parsed = yaml.parse(content);
    if (Array.isArray(parsed)) {
      for (const v of parsed) {
        if (v && v['name-code']) {
          variablesByCode[v['name-code']] = v;
        }
      }
    }
  } catch (e) {
    console.error(`Error reading variable file: ${varFile}`, e);
  }
}

// Helper to generate a message schema string
function generateMessageProto(varCode) {
  const variable = variablesByCode[varCode];
  if (!variable) {
    return `// Warning: Variable ${varCode} definition missing\nmessage ${varCode} {}`;
  }

  const msgName = varCode;
  
  // Extract explicit properties
  const properties = [];
  if (Array.isArray(variable.properties)) {
    properties.push(...variable.properties);
  }
  
  // Infer properties from default: value map if explicit properties are missing
  if (properties.length === 0 && variable.default && variable.default.value && typeof variable.default.value === 'object') {
    const keys = Object.keys(variable.default.value);
    keys.forEach(key => {
      const val = variable.default.value[key];
      let fieldType = 'string';
      if (typeof val === 'number') {
        fieldType = Number.isInteger(val) ? 'int64' : 'double';
      } else if (typeof val === 'boolean') {
        fieldType = 'bool';
      } else if (Array.isArray(val)) {
        fieldType = 'repeated string';
      }
      properties.push({ name: key, type: fieldType });
    });
  }

  let fieldsStr = '';
  if (properties.length === 0) {
    fieldsStr = '  string value = 1;\n';
  } else {
    properties.forEach((prop, idx) => {
      const fieldType = mapPropertyType(prop);
      const fieldName = (prop['name-code'] || prop.name).toLowerCase();
      fieldsStr += `  ${fieldType} ${fieldName} = ${idx + 1};\n`;
    });
  }

  return `message ${msgName} {\n${fieldsStr}}`;
}

// Helper to find target entity variable
function getTargetEntity(mesh) {
  const returns = mesh.returns || mesh.returning;
  const expects = mesh.expects || mesh.expecting;
  if (returns && (returns.startsWith('EAMV') || returns.startsWith('EAIV'))) {
    return returns;
  }
  if (expects && (expects.startsWith('EAMV') || expects.startsWith('EAIV'))) {
    return expects;
  }
  return 'EAMVDefault';
}

// Transitively collect variables used as property types
function collectTransitiveVariables(varCode, collectedSet) {
  if (!varCode || collectedSet.has(varCode)) return;
  collectedSet.add(varCode);

  const variable = variablesByCode[varCode];
  if (variable && Array.isArray(variable.properties)) {
    variable.properties.forEach(prop => {
      const type = (prop.type || '').toUpperCase();
      if (/^(EAMV|EAIV)\d+$/.test(type)) {
        collectTransitiveVariables(type, collectedSet);
      }
    });
  }
}

// 2. Parse capabilities and group by package and entity
const packagesMap = {};
const consumerRegistryManifest = {
  generatedAt: new Date().toISOString(),
  contractsRoot,
  packages: {},
};

for (const capFile of meshCapFiles) {
  try {
    const content = fs.readFileSync(capFile, 'utf8');
    const parsed = yaml.parse(content);
    if (Array.isArray(parsed)) {
      // Derive package path relative to contracts directory
      const relativeDir = path.relative(path.join(contractsRoot, 'src/main/contracts'), path.dirname(capFile));
      const packageName = relativeDir.replace(/[\\/]/g, '.');

      if (!packagesMap[packageName]) {
        packagesMap[packageName] = {
          packageName,
          entities: {},
          variablesUsed: new Set()
        };
      }

      if (!consumerRegistryManifest.packages[packageName]) {
        consumerRegistryManifest.packages[packageName] = {
          packageName,
          entities: {},
        };
      }

      const pkgInfo = packagesMap[packageName];
      const manifestPackage = consumerRegistryManifest.packages[packageName];

      for (const cap of parsed) {
        if (cap && cap.mesh) {
          const mesh = cap.mesh;
          const targetEntity = getTargetEntity(mesh);
          const context = mesh.context || 'general';
          const capContext = context.charAt(0).toUpperCase() + context.slice(1).toLowerCase();
          const serviceName = `${targetEntity}${capContext}Service`;
          const methodName = cap['name-code'] || mesh.method;

          if (!pkgInfo.entities[targetEntity]) {
            pkgInfo.entities[targetEntity] = {
              services: {},
              variablesUsed: new Set()
            };
          }

          if (!manifestPackage.entities[targetEntity]) {
            manifestPackage.entities[targetEntity] = {
              services: {},
            };
          }

          const entityInfo = pkgInfo.entities[targetEntity];
          const manifestEntity = manifestPackage.entities[targetEntity];
          if (!entityInfo.services[serviceName]) {
            entityInfo.services[serviceName] = [];
          }
          if (!manifestEntity.services[serviceName]) {
            manifestEntity.services[serviceName] = [];
          }

          const expects = mesh.expects || mesh.expecting;
          const returns = mesh.returns || mesh.returning;
          const requestStream = !!mesh.expecting;
          const responseStream = !!mesh.returning || mesh.stream === true || mesh.subscribe === true || mesh.type === 'subscribe';

          entityInfo.services[serviceName].push({
            name: methodName,
            expects: expects,
            returns: returns,
            requestStream,
            responseStream
          });

          manifestEntity.services[serviceName].push({
            capabilityCode: methodName,
            methodName,
            requestType: expects || 'google.protobuf.Empty',
            responseType: returns || 'google.protobuf.Empty',
            requestStream,
            responseStream,
          });

          if (expects) {
            entityInfo.variablesUsed.add(expects);
            collectTransitiveVariables(expects, pkgInfo.variablesUsed);
          }
          if (returns) {
            entityInfo.variablesUsed.add(returns);
            collectTransitiveVariables(returns, pkgInfo.variablesUsed);
          }
        }
      }
    }
  } catch (e) {
    console.error(`Error reading capability file: ${capFile}`, e);
  }
}

// 2b. Validate before anything is written. Every message a service names must be
// defined by the contracts, or protoc fails later in every language. The proto
// distribution broke on 8 Dec when a service still named EAMV27061/EAMV27062 after
// the contracts had moved on. Fail here, loudly, with the door that is wrong.
const problems = [];
for (const [packageName, pkgInfo] of Object.entries(packagesMap)) {
  for (const [entityCode, entityInfo] of Object.entries(pkgInfo.entities)) {
    for (const [serviceName, methods] of Object.entries(entityInfo.services)) {
      for (const method of methods) {
        for (const code of [method.expects, method.returns]) {
          if (code && /^(EAMV|EAIV)\d+$/.test(code) && !variablesByCode[code]) {
            problems.push(`${packageName}: ${method.name} (${serviceName} of ${entityCode}) names ${code}, which no contract defines`);
          }
        }
      }
    }
    for (const code of pkgInfo.variablesUsed) {
      if (/^(EAMV|EAIV)\d+$/.test(code) && !variablesByCode[code]) {
        problems.push(`${packageName}: message ${code} is used but no contract defines it`);
      }
    }
  }
}
if (problems.length > 0) {
  console.error(`Mesh contracts do not compile to proto (${problems.length}):`);
  problems.forEach((p) => console.error(`  - ${p}`));
  process.exit(1);
}

// Remove every generated service and entities file under the apps tree before
// writing. They are rebuilt from the contracts on each run; a service whose door
// has since moved on (EAMV27062 after the portfolio contracts changed) otherwise
// stayed behind and named messages that were no longer generated.
function removeStaleGenerated(dir) {
  if (!fs.existsSync(dir)) return;
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) {
      removeStaleGenerated(full);
    } else if (entry.name === 'entities.proto' || entry.name.endsWith('_service.proto')) {
      fs.unlinkSync(full);
      console.log(`Removed stale generated file: ${full}`);
    }
  }
}
removeStaleGenerated(path.join(systemContractsRoot, 'src/main/proto/community/apps'));

// 3. Generate and write the .proto files (entities.proto and <entity>_service.proto)
for (const [packageName, pkgInfo] of Object.entries(packagesMap)) {
  const { entities, variablesUsed } = pkgInfo;

  const relativePath = packageName.replace(/\./g, '/');
  const targetDir = path.join(systemContractsRoot, 'src/main/proto', relativePath);
  fs.mkdirSync(targetDir, { recursive: true });

  // Clean up old services.proto if it exists
  const oldServicesFile = path.join(targetDir, 'services.proto');
  if (fs.existsSync(oldServicesFile)) {
    try {
      fs.unlinkSync(oldServicesFile);
      console.log(`Cleaned up old Services file: ${oldServicesFile}`);
    } catch (e) {
      console.warn(`Could not delete old services file: ${oldServicesFile}`, e);
    }
  }

  // Write entities.proto
  if (variablesUsed.size > 0) {
    let entitiesContent = `syntax = "proto3";\n\npackage ${packageName};\n\n`;

    // Scan variables to see if we need WKT imports
    const wktImports = new Set();
    variablesUsed.forEach(varCode => {
      const variable = variablesByCode[varCode];
      if (variable && Array.isArray(variable.properties)) {
        variable.properties.forEach(prop => {
          const propType = (prop.type || '').toUpperCase();
          if (propType === 'ELVT1018' || propType === 'LISTVALUE') wktImports.add('google/protobuf/struct.proto');
          if (propType === 'ELVT1031' || propType === 'TIMESTAMP') wktImports.add('google/protobuf/timestamp.proto');
          if (propType === 'ELVT1032' || propType === 'DURATION') wktImports.add('google/protobuf/duration.proto');
          if (propType === 'ELVT1033' || propType === 'EMPTY') wktImports.add('google/protobuf/empty.proto');
          if (propType === 'ELVT1034' || propType === 'STRUCT') wktImports.add('google/protobuf/struct.proto');
          if (propType === 'ELVT1035' || propType === 'ANY') wktImports.add('google/protobuf/any.proto');
          if (propType === 'ELVT1036' || propType === 'FIELDMASK') wktImports.add('google/protobuf/field_mask.proto');
        });
      }
    });

    wktImports.forEach(imp => {
      entitiesContent += `import "${imp}";\n`;
    });
    if (wktImports.size > 0) {
      entitiesContent += '\n';
    }

    entitiesContent += `option go_package = "${goModulePrefix}/${packageName.replace(/\./g, '/')}/entities;entities";\n\n`;

    variablesUsed.forEach(varCode => {
      entitiesContent += generateMessageProto(varCode) + '\n\n';
    });

    const entitiesFile = path.join(targetDir, 'entities.proto');
    fs.writeFileSync(entitiesFile, entitiesContent, 'utf8');
    console.log(`Generated Proto Entities: ${entitiesFile}`);
  }

  // Write <entity>_service.proto files
  for (const [entityCode, entityInfo] of Object.entries(entities)) {
    if (Object.keys(entityInfo.services).length > 0) {
      let servicesContent = `syntax = "proto3";\n\npackage ${packageName};\n\n`;

      // Import entities.proto
      if (variablesUsed.size > 0) {
        servicesContent += `import "${packageName.replace(/\./g, '/')}/entities.proto";\n\n`;
      }

      servicesContent += `option go_package = "${goModulePrefix}/${packageName.replace(/\./g, '/')}/services;services";\n\n`;

      // Generate services for this entity
      for (const [serviceName, methods] of Object.entries(entityInfo.services)) {
        servicesContent += `service ${serviceName} {\n`;
        methods.forEach(method => {
          const reqVar = variablesByCode[method.expects];
          const resVar = variablesByCode[method.returns];
          const reqName = reqVar ? reqVar['name-code'] : (method.expects || 'EmptyRequest');
          const resName = resVar ? resVar['name-code'] : (method.returns || 'EmptyResponse');
          const reqStream = method.requestStream ? 'stream ' : '';
          const resStream = method.responseStream ? 'stream ' : '';

          servicesContent += `  rpc ${method.name} (${reqStream}${reqName}) returns (${resStream}${resName});\n`;
        });
        servicesContent += `}\n\n`;
      }

      const serviceFile = path.join(targetDir, `${entityCode}_service.proto`);
      fs.writeFileSync(serviceFile, servicesContent, 'utf8');
      console.log(`Generated Proto Service: ${serviceFile}`);
    }
  }
}

// NOTE: Manifest generation moved to eapp-system-contracts/tool/generate-consumer-registry-manifest.mjs
// The proto files are the authoritative source; manifest is regenerated from actual proto syntax
// This ensures consistency: responseStream flags always match actual proto "stream" keywords

console.log('YAML to Proto compilation completed successfully.');
console.log('Next: protobuf-distribution workflow will regenerate consumer-registry-manifest.json from proto files.');


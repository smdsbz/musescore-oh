import planImportTest from './PlanImport.test';
import tonalityTest from './Tonality.test';
import partSwitchTest from './PartSwitch.test';

export default function testsuite() {
  planImportTest();
  tonalityTest();
  partSwitchTest();
}

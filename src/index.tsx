import {
  requireNativeComponent,
  UIManager,
  Platform,
  type ViewStyle,
} from 'react-native';

const LINKING_ERROR =
  `The package 'nevermet-native-keyboard' doesn't seem to be linked. Make sure: \n\n` +
  Platform.select({ ios: "- You have run 'pod install'\n", default: '' }) +
  '- You rebuilt the app after installing the package\n' +
  '- You are not using Expo Go\n';

type NevermetNativeKeyboardProps = {
  onImageChange?: (event: any) => void;
  style?: ViewStyle;
};

const ComponentName = 'NevermetNativeKeyboardView';

export const NevermetNativeKeyboardView =
  UIManager.getViewManagerConfig(ComponentName) != null
    ? requireNativeComponent<NevermetNativeKeyboardProps>(ComponentName)
    : () => {
        throw new Error(LINKING_ERROR);
      };

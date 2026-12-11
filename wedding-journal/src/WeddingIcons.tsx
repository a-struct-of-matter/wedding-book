import bouquetIcon from '../../wedding-icons/icons/bouquet.png';
import calendarHeartIcon from '../../wedding-icons/icons/calendar-heart.png';
import cameraIcon from '../../wedding-icons/icons/camera.png';
import envelopeIcon from '../../wedding-icons/icons/envelope.png';
import guestbookIcon from '../../wedding-icons/icons/guestbook.png';
import heartInfinityIcon from '../../wedding-icons/icons/heart-infinity.png';
import heartIcon from '../../wedding-icons/icons/heart.png';
import leafSprigIcon from '../../wedding-icons/icons/leaf-sprig.png';
import lockIcon from '../../wedding-icons/icons/lock.png';
import photoUploadIcon from '../../wedding-icons/icons/photo-upload.png';
import quillPenIcon from '../../wedding-icons/icons/quill-pen.png';
import ringsIcon from '../../wedding-icons/icons/rings.png';
import slideshowIcon from '../../wedding-icons/icons/slideshow.png';
import sparklesIcon from '../../wedding-icons/icons/sparkles.png';
import wreathIcon from '../../wedding-icons/icons/wreath.png';

const icons = {
  bouquet: bouquetIcon,
  calendarHeart: calendarHeartIcon,
  camera: cameraIcon,
  envelope: envelopeIcon,
  guestbook: guestbookIcon,
  heartInfinity: heartInfinityIcon,
  heart: heartIcon,
  leafSprig: leafSprigIcon,
  lock: lockIcon,
  photoUpload: photoUploadIcon,
  quillPen: quillPenIcon,
  rings: ringsIcon,
  slideshow: slideshowIcon,
  sparkles: sparklesIcon,
  wreath: wreathIcon,
} as const;

export type WeddingIconName = keyof typeof icons;

type WeddingIconProps = {
  name: WeddingIconName;
  className?: string;
  size?: number;
};

export function WeddingIcon({ name, className, size = 24 }: WeddingIconProps) {
  return (
    <img
      src={icons[name]}
      alt=""
      aria-hidden="true"
      className={className}
      width={size}
      height={size}
      draggable="false"
    />
  );
}

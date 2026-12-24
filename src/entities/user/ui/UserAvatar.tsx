import Image from 'next/image';

import type { User } from '../model/types';
import style from './UserAvatar.module.scss';

type UserAvatarProps = {
    user: User;
    size?: number;
};

export function UserAvatar({ user, size = 100 }: UserAvatarProps) {
    return (
        <Image
            className={style.avatar}
            src={user.avatarUrl}
            alt={`Аватар пользователя ${user.name}`}
            width={size}
            height={size}
            loading="eager"
        />
    );
}

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267139;
	b=ngVsyqg0OZW1WxNqb0U41y6ATq+iYF71hJLnI7LSllRHBJPBlwLEsK5sMKlLqqjAhjX7
	 3mtPO3YsCxp7wd8XpH10r2phRF1WuZtWqijEXe6Bob7CU17iwbxTWO9gVtavKGsUvrBDS
	 XHesf6e9NbfuRVOuuXCguBy0AD5FnZEhSwf8HU2OxweyRy89PBqZph+ce6zLOQ9lnweZP
	 EHefVila2o5lcZGPDWsL7R3qbj2z+jY7L1pduB1Vzg2JzNzSVMXPKiGSRgUh5o5gwmgYj
	 ejIfusSVGeJh0c9mMzCZot0KGXRCSyDBGPgIpWP4DQzDbChYauay+zf98MghZcHBi2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
	b=Lz/8npE20Pqk8IFtriou0TC3RB+KNqSJ6XsHTJMTykwo4qFkGqe/X6lzruIQ2PH2NYoZ
	 Ge5/Dq/tff/bBxHRJUHhJ1ykF6Dt1gLIq5xWHKSPetmr2ZqJV2dO/bNAWveb6kt6m8xOI
	 +28fKhjehxlPd8lblAvpCUN2GAQ7a42HqUK1915s28wWytDKLoGhLqwV8cAyle7yz+t0C
	 2imt6w7aCFTf+khSJpMiGYEC7sn98Eygc6I+q8fg4GdVbczfS6Apu+vGMpRWtdkdBTLeA
	 9nrqkSgcH3vmsMVELa2/tlgaQbYgglUycuecFzo1oSspU6G8fNOal+MPJeDemg5yj4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pW6ZFHf7;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E31E606A327
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 16:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E31E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pW6ZFHf7
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so23339255e9.2
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 08:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267138; x=1797871938; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
        b=pW6ZFHf7FjSH/sBDgdkpM9f4Lhh/j+0FzPydBBBkZBM3SEZD6+JodLCmTTl3UVVPhc
         2AZMAbzMPBKhx2Hv0eF3ZpuvMpu1c0batTp273RMkCY74lWtmy7Yf6SgeZlnNlwKvD1g
         tksPN9/jCd2Q1CGSDxGkgJb3pm9xMxaO7H34kDe0BeV0nxdQC96SJVrDBPSSxBDl/eyr
         ME7pBlqY6r4l41BS+cnCeWFgkLaGueWNCy46rmc4ljRE9ApsgpCkSSImthyVINSrX9/W
         wkMnui+xrT65dalxtiBWceLSFf+HHGirzkNIv9JQgPl5uuRkYSRPmZ+ScnE7xcIJjpw+
         enjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267138; x=1797871938;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
        b=zfRUWTxaFYLp7x6pwSdZYzLJZX9a38kv88VfhmdYt34tETjGv8c0qPSm2YO5qqG8nR
         LFu5oKnkOxq7d6VNV/ouWaKJMNFeOzevV2+u31n9L9jWoD/nMRoNOuB4Z0R/89/25EAJ
         P7owIfyXxWwK5wmDX1+A09PEupU6Etmkvdfp5e9PPkEh8XyCLeuvItYqjM+1ZA4jm/Et
         hJ6AnGIJrRhxdqujEJst0seZJzyUsab50Ye8jZm7Mnvk9OlkmALP2AsD/WfZJtjOzZvo
         B0PWvYv5UqhxvWiBDTVcA7Lj0S0Xyaz5U0NfjgmieWMfJtx0TGQ7Dlft7L8YGguIiZE/
         vxJg==
X-Forwarded-Encrypted: i=1; AL+hErG0r7YUFBLD3zf6jPQphHgoXUVFbjR/vGyrNOsPYTTaaa++bchpI2Q9aBcyzHwQg+VdLk97R/u+Km0OIeqjCTmr/y61Sg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+KnMNgMVYxZN9xLMW2lmlHfHP3S/YVlm7kUynNRlUGJIYZ7vd8
	5vL+i8TcmAz8bn97bkd09lqkSjuup7upEQGc212X3GRKmbfytlIXmz7s
X-Gm-Gg: AZFdTZcuKVXqVt3SkZrr2416YrFI3DXH1bcBlMw8i7kd+PdmM3nl4aQFUVdex5ZkG4n
	QFICar+E+y6IAdTre8KT7wi/vnm1gLq2YIKMqOI4Gzvy57WYPi4x0JHKWrnu1SJOl+5Zr9WkEYU
	2uIuprSKnLZhk7LgWc9KZ3SxZ3OFb78ZOhusx0ZLK0gSNjD9bE9lOX5DP9+4/62PLTCmVxxSxqD
	rBCLqt8CnSR9CJnMnX3XZRXEEkjdDRPGFywUQ5wakqhLhU4LE/Lj4rGMaOss+Ev9YakmuotwgsZ
	5jU+FIoshL/knZPQw4bW9GUNbYT6Qq5UKSTEqB3qtJG7MXjgzSqDTSlE4TcPZTjiP2eLcrwPMh2
	WDoeGLXGWJ/kBCPcbjl6LCchrUUer1hJm3yG96s7K8tVedIakZyjHcdItqaQcBW8nlSJLbRvvnf
	gtbbCmKKrwTI1tcRbthY69jt+rgzbDm4eYNzPIlUmbZwcrRsHwAaMsZ2J+7lYingD/1UvYIxdQi
	kxPXhEVvuU6g7vI/edkkTri0nvJWTG/PafpL6mlPm+DiUVvj6moAOAKuErDPyxiD1+4VSkCSHxE
	iIbYSlHt2Vmlzt9m4pQv6HUhPyPoejoo+espST4w6keiV3MD4peGwZcjouxMp5mB0dqgTZ197+d
	ezzrSepfXglkTIn303ZuKp5LAEGwBR1GJQm9nSH69+oX/y15ltVBpiyLOBTU=
X-Received: by 2002:a05:600c:b8d:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bc367893c8mr127776285e9.0.1797267137572;
        Mon, 14 Dec 2026 08:52:17 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89709b39sm10802595e9.3.2026.12.14.08.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:52:17 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH 0/1] drm/qxl: ping the host from a delayed work while release fences are pending
Date: Mon, 14 Dec 2026 17:52:04 +0100
Message-ID: <20261214165210.150107-1-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel-mentees@lists.linux.dev
List-Id: <linux-kernel-mentees.lists.linux.dev>
List-Post: <mailto:linux-kernel-mentees@lists.linux.dev>
List-Help: <mailto:linux-kernel-mentees+help@lists.linux.dev>
List-Subscribe: <mailto:linux-kernel-mentees+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-kernel-mentees+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-kernel-mentees+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this patch, you must first apply the patch I created for a
previous qxl bug that prevents you from doing anything in the WM.

After fixing that bug, the system would freeze after a few seconds,
displaying the message:
"[TTM] Buffer eviction failed" approximately every 15 seconds.

I created this patch with the help of the AI Kimi Instant High.

Link: https://lore.kernel.org/virtualization/20261122151629.223013-1-megia.oscar@gmail.com/

Óscar Megía López (1):
  drm/qxl: ping the host from a delayed work while release fences are
    pending

 drivers/gpu/drm/qxl/qxl_drv.c     |  2 +
 drivers/gpu/drm/qxl/qxl_drv.h     |  4 ++
 drivers/gpu/drm/qxl/qxl_kms.c     |  6 +++
 drivers/gpu/drm/qxl/qxl_release.c | 61 +++++++++++++++++++++++++++++--
 4 files changed, 70 insertions(+), 3 deletions(-)

-- 
2.56.1


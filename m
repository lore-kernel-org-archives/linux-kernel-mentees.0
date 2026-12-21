Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881169;
	b=E1uRuYDvydD1rCA17+7NAyk6vBmC8PcMA4iMjD8VMfCIUBjZaLaim1wBb+Z2T4JyPSbv
	 4CZ9UygxwtMDWJvFBQHJO5lmLkm+2KGIqSD3qE/DGmGyUGipaZr9z1XvkMfPaJ066ytXC
	 a6PUMcMBt/CIPlLx2XoSMcZJR9l2sxFGId9XgYpCwOmlAfHIKPbhEwv5Z9IIyxjQBFVJb
	 KpRNxGeZ4wYMnZwrfSXqCwnNccfGIfpXoMPjXnZvs1PRYMcXeqI+qovbO9SOFF27mYg/s
	 Jn/3w0J0NDwNoSaThU7X3w/RDli2odrGU0JNZZBQrGof8165soY7RAh9wM0+GAG/1wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
	b=OBhoGZOgNn/2InPWki/i9ben3vZtkv77ZfwegdGnuP8lhlKMbFMBvqfJV7Po3hVYrlZV
	 aPbVEShS9UBnxsFS4N4pnA3cHRm8e2XgG/3/j/FzmgDDrBee8KCdb40zV+d+/jyeSYZtX
	 PE+kaMTNaJ2XIsN/x63NgKcxajK9mcd0GwTM6SkuKdmOznKXMyEo5CqsQpF8W3U0hDyDb
	 QVIWsD9JWeH7hH4hu2FW/nDRwBB2GJfZYDNdMIyC89YHR8uCpsgxeI7cZaMxBByq4bL8C
	 MkfJuvEsfud4tR7Gs9NqgOHVmMsvfmfJwItMm8Ypd7Ogvko49pug498eA5Ec3gP5NcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epHerZEu;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E22606A330
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 21 Dec 2026 19:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E22606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epHerZEu
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so637465e9.0
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 21 Dec 2026 11:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881167; x=1798485967; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
        b=epHerZEulaBisYgG53c9WVfGH3H7KwP+EKuV4HYS/W2pzz9eW4qjTcvFLyqGxQlA0a
         fXw0BsCCM6jDztL8EA+Yif9mzbfLY2WQFxxpZvuKBV8NgbKRgiPQSqCYzI5l9gwPBrMo
         aGj+tuQZWirkAYd3UXSC30kp4gFup6tuRblHILHdnHdUa3eqBOr5UcG9zpxjOrXzgLpt
         Qo/o7oPCIy52y5rzu80jROy/mGVy2jcVGQOzGJAZ3ixx6nHehGn09DXFdqLsoqbbRcOY
         XNhmWEupCD3vflYWIeGlWOLpqqWUTO/AxVlEB3TZt3KSW39OjKxBmuh1QDBex2c0riK2
         7sxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881167; x=1798485967;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
        b=bLYd2bdpFqCqMmYWRH95X1RHA+XlQ0QCNDyp4kgyN7+/7Zw0Sb4eCrqQOt2sFGEBnB
         TsoU+hmzpjqi+uMcgOu993OKaO4pYl499cBiBf0gSNFlsC7ki75kxwAm4CcxbEoNbYBU
         pZTss8y4/uFvy1Qdzn82ZTLf/O/8hHiEQSi2yN1YZu7HsUXw6rokTsp846HTMOcR0eTR
         ehVzGkx/4pe/j7iADXNqcSRlDGeAoHcl4JcQJasXwIEa6JmjP7/QIx3LukQRdesJ6dVn
         NFMiF3aVCc9kXg190kGABEy6NpudF05/2eay95S8TXcAHJ013HEE13ysuSmiTSvQOIEe
         gj8w==
X-Forwarded-Encrypted: i=1; AL+hErFP+WJEJF0ctFgCffMfYzBalqrFrpWm3R9QVBfNeu0/lW2yJQx0j9crOekv9Awxf0Fvx5FIG0GsDaK+8Ye8FkaqUZP6yQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEUhiQNNkopnhEyJXDvlz5xacCpnk6gDGl9oY3oZCeC3ta/mx2H
	OIMMoJhoo6EF3GHvly0vAClIOt1dC2GetIZ/YrL80QMHZpxsTlut6IOP
X-Gm-Gg: AZFdTZeAl1kmrhoYSsk2wpLEK20C+pIsm+eTPXS2omy3tZuQdoBiByNOEQLSDA5DD5p
	lc9aPvD4O65R3yPelrxcThOdtTQWjgU4vodIggM95W0taC2L4BEdRqaNJaq9fdSjiv4PQWXy1hI
	1xCpCvI4+dUMg5qRCDne760kbr7SvnLr6zVw50NkGasM7K1nySivZfSRbBXK/Y6zVYqtMrXvrSp
	BZuj4YILH7MWDJNxI/hMut2mDdKXyfmQTR6ZSdixKADBbiHijnxti9FIaw/NI9yVK+xBJzrAW7v
	6LAvrUfldoES+1xCMV2v1snDfzynAGuQs3Iwt01cypQ3O+kgZ55yt2dMrzJmafGJpBaUNHfVYri
	cUz5QwyJCfYZ93b6dOW5r6xQ9pKRygRPPTKovQKpJKIz9OxcgUv/3d7C9s0WGWgSV4bUJqyEatM
	f7pa9215LnT0k4xd2b+Tn/DNaK31cwIPjWhjMfwLtYrowUJeD1FDjsLNsqDjiCMqWkC58zNfcTQ
	9C1kxktCE06QlagtC0YOOzSKFRv/cepmCBLZn3NhmFuggDBhtiIO8u6ilb6e+DEOdpyYqX04SgF
	zQRloPV8yGQvlBh/qfF0O2GjB13rB3HV3ODaH5gNz8Lswipc2R+pr75CuFk38MRe8Nbu8c0xMyA
	PK2IjrqovshrPuZKIrY1++8JDx/ibqLHw58e8iA==
X-Received: by 2002:a05:600c:698e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdb2569bacmr151022665e9.19.1797881166786;
        Mon, 21 Dec 2026 11:26:06 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm16381354f8f.28.2026.12.21.11.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:26:06 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH 0/1] drm/qxl: fix lost release ring notification in garbage collection 
Date: Mon, 21 Dec 2026 20:25:45 +0100
Message-ID: <20261221192552.2467945-1-megia.oscar@gmail.com>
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

After fixing that bug, following an overload of the X terminals,
the system would freeze after a few seconds, displaying the message:
"[TTM] Buffer eviction failed" approximately every 15 seconds.

Before, I created patch for same issue, but different approach (ping
every 100ms to empty ring). I investigate deeply and find root cause.

I created this patch with the help of the AI claude.

Link: https://lore.kernel.org/virtualization/20261122151629.223013-1-megia.oscar@gmail.com/

Óscar Megía López (1):
  drm/qxl: fix lost release ring notification in garbage collection

 drivers/gpu/drm/qxl/qxl_cmd.c | 64 ++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 27 deletions(-)

-- 
2.56.1


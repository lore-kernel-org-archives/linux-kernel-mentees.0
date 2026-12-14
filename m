Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267173;
	b=O5k4TrrQ7+P/tkNx3K5vvWmH79snHaBrL+IPkCJgzCR5zV7zIXZKCwI0aO3Gw26y7wFY
	 dZJrWu3kTj6eGG9SLwBxs8RLOyYO5d0SWROJlShFa92cwJQOoi5eS4qc3Al6ib3An7lHL
	 KhYIEQbQY+KAp0+dZQ2JUL3YGLzK6b/O+DsOYw/f32J8WfVCvpwamSwq11bWZ09Ps+NsB
	 zDmjF7qqHn3tZQHBnDyiNX4PGcmDuIPaLBFHnYSFMXaLQQh1C66L5hUNtGMFRf6NwwimI
	 ZNev7wdMjaUCbq8QuTaPLOFoh0oDiJ3u/p3zQ1QdNu+RU8L/JDtu8QzUI8mIM/8My9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
	b=Dk009JurpkhIvaxcMHccv35n7cWKP1ZjsxxzsHMxsK2euftkyX/pFvVqe50qflxkLUlg
	 14Mff8F9xEMLFc4t3plQk4xEU3weuITxLrdLJOy+AJX6/jRt9jqrprnBkA1Qg89rG7eo5
	 PRjoZwOZJfCAM5LvRuSa/fhnSk8X+ICopSGhJH+eOnEHaGcA52RBlJcmicZ7qQeEtI809
	 Rdc7z06qdnRp9i4LXIYHIAoTn7qkEehncF2EUEw/NWY7SEOV8JVrPAOHtuple6Bp89EN8
	 M7fB2K2gJzgN4Gk3dmC1CjtszIvFmP454ze51P+Wxe68BWNB53Z+Vqssfxy0HBQe0qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y0N/Kdmp";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F434606A32D
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 16:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F434606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0N/Kdmp
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so2252730f8f.3
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 08:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267171; x=1797871971; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
        b=y0N/KdmpByEXEjoWlhbZac6D3dB7Jy6WHAUJM8w638xh8VPseYdFs4sj4KmEnMFEff
         4fduKsn9o84/aQBqd7xUvAWhhz01Ht+mOcx4KFjHUkGcCcbIpmkC+arvJjbr/VBg86wS
         Y0vGlJEesyDM7GDr2DHFYlRmZ1uxhNRyneTFccxczqb8Nrp9age4bOYQ2V/gE1+yg8Ve
         U7wMpQjK0vo5L9WgYFdPLpDV4zA4v8UyG5b0ehq7cnenVP9Jicd1x+IXhlXLQS2B+V9M
         EOSNjf6g4qi+yiF1HQAsLs14a+YbsbcpikA/XdhUBg+m+AXjPo2U2G6gJhyPuAp0Qm/Y
         Jp0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267171; x=1797871971;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
        b=uWHJpNI8OC9G4KYZgo39pwPUf/3cEOdJBblnmc5hupET/uXetrRbmLhAITVgADE4Nz
         ZtZPnxpVfoYjpNusNuwjCbBYrwg/S6vkf706y66zFh3qvLmnGNC+N2xbZKfB9+MMOGBw
         CAB4zB/o7955zrE1+bSMt1+dYvDDaCgHBUvLtquFWPYOogHrH2KkyYyWLiVdfGgWvvXn
         az3cPrHEd6+03g68v8t5aDOW4pEagx8sdbtS9sShA6jt/9bovJ/sW69SR+nWk3Kx0iam
         gC7hyYADXfYDypj6S+SaqXzg3ZnAbSwpgKG7eGrsiy+Tr91b5TAGyvK/E/5723M0/gZf
         oh8g==
X-Forwarded-Encrypted: i=1; AL+hErGjUmhuW3Qt80+6mvtkflGV3dWbiJrxbdRoOJzn7zrLpnRCJYEM3VioL4ntWk64AB4a6EIMptEsji0Hh/x3YA5P3fhKFw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/b6lkNpl0edq2ZxgwoUrFDxWASaRVTDPxXF0GbzCukdxmZx3N0
	UTyVuMbGUnJN2Xqp0Dixe+oSAx0xM7IqJ/evN43SoAs1Yp1eKjA4S640
X-Gm-Gg: AZFdTZeVcbuq5yJV7bLKZI41yDnyj9tcBPQpBKAPp6iBmHvUmLlvVqobtIk2wGY6rjh
	Yse9nNXhkISlFDUt04jrhrJpRkRQe5Q6yvtadzde2NRiKUAeXKDypOyf46HsgErC9zFlsjEyeDu
	TGLeLhVj7ptOFU44yTFwHTdPnjsnyBzWSglAIvG8hmyrFHiMF5YPDGAEMh3UkiwBESXysDcTMBw
	Dz2IH6HhMEqJTWyBesEkHvT653al3DWAaQJcqKwDd9dEqZFuxbKB4xqdLVvMQ6mVc9WmkUaUDkT
	7mFR2z2KPEWVSLDQCDU+YLxIZAs0c4/D7c7fyjApr/Dr/2Tf9Eg77GZOfwQx3zBY6bc0J5zHvHY
	XjnT8AhwphWIDtBJIy4JM81kVmpas9gQEhDLREGoWXf78stdeUqNb9EAsLWkaMj+1s+PXyCARii
	PwooKpAoykEFpcq6lb3pQeG2MG1l0LMYR/+pM6UFXF15SX97USFGr7WVeHAfodcA7HfG8ZtWlIY
	ucoGuG2hsrsZpQ0uVntdPB4jnqpLH3ObPExwrzOfy76eJbdxkwdlT/2O8hCwslaXagM1j9PCodY
	mG4IKFzdHmPf4k59d0wQfnLyvI3b7AXDnkG8b50yLL5gXKhf+ZbaCz68Xg8ELRTGYE+25mrig7v
	xvN6Y3akrKVoFOIi0Fbtru8KrDiqLW8w6jiLiXA==
X-Received: by 2002:a05:600d:82e1:b0:4bb:ac7a:23f7 with SMTP id 5b1f17b1804b1-4bc368c580cmr125753235e9.26.1797267170865;
        Mon, 14 Dec 2026 08:52:50 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm10019185e9.13.2026.12.14.08.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:52:50 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH 0/1] drm/qxl: ping the host from a delayed work while release fences are pending
Date: Mon, 14 Dec 2026 17:52:28 +0100
Message-ID: <20261214165241.150150-1-megia.oscar@gmail.com>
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


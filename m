Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363459;
	b=bAD9j424eYOJxVMo+HO9JuCPN+1ZKJWnT8HkyDiHJcivd1Kepl1w85nqqzBD3J3YBb3i
	 xYXqHFGFZ92j103MBLayGLX3Xl2ecmkQZ6G9k6ysdtAuqevEYKprYmMyCjw2vZspPXNPn
	 D/QAMQi1NeqzCiX32n31YKOYUXzjx1aR3GTBYNrNR83GejDF7h6EVKPEN+v4kQ3pYlCZ9
	 vbysH/p0wyrggZhEkuAX6UQwLaxm+Y/JJoKQgHjjSWvKN5KQnTUt/bGriSXHoCkNexOAB
	 Utci2eLf8Kg1r5ls1AZSKMk+J659nR+GVQHQfN/06JRbtcsac94brCHog3kSmnNQarA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sfdtX+AMk0GV0DFugLCQwp2uj2b2EuXXPOZwDXZXvyA=;
	b=nOpnOIS8QuUXUc1s+ZRLOjoE3HSySK5/3Cv69/Ot8CiCH5/xpl/ClUGqKsPpOvrYTs4e
	 g8eF2vHeYie8etLVJ2CfpfZDJiMNEdYJmCvkFSU6kKb9ArY15ymvhmB4gKfxT8izPhQZ3
	 ldwZv9nMY3tDa8FNmQkcLVLIjtK9ljzVsipFZZIZxOZwOAvH/mWGRdHRgCsfclY+rIYtp
	 fNk5UqTuvBmHDTQD6UU8jxQi1XEysuu0YMMFF4X6/1RHNXWa0Y+pb+kWRgLdXfUELnWmH
	 sg9fCj8frnqt8NXyb+zXYRY0ET+93syx/s9mJaNKVZdFkTjwz6OFsk5EndJ6jg24Dtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzLxME+L;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A783B606A691
	for <linux-kernel-mentees@lists.linux.dev>; Fri,  4 Dec 2026 05:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A783B606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzLxME+L
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so455180f8f.1
        for <linux-kernel-mentees@lists.linux.dev>; Thu, 03 Dec 2026 21:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363457; x=1796968257; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfdtX+AMk0GV0DFugLCQwp2uj2b2EuXXPOZwDXZXvyA=;
        b=pzLxME+LxubEQoFLeweBvI98aAtVhNo5dVXik90yNlEhib9CqbPd+CC6KIoeMdFTB+
         d4aqO0UW3mP8d2Di1kTSSI8N9F9na7gMdxptl7JxdETcomX46bEjq52gfGhdzZwimri9
         tmTChNsKlyIeCudy6GXj9LkR4Jic85pKf8GaZ5k6LZnoKjGZSNbzaEt/PxIsvywWasBr
         2MsKL7Pi8F8kvmb3FlRKk/JE2hmq7vAazDbwOGyIUkSB4u00q/ZTxpmktsGcHU43+dmB
         BSrUrbX+I+jYTlQi+Ts0cLiEKMp16OPM5zGJSGWQGParbj8uY+z5oqvugR6gXxdKNgze
         0xlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363457; x=1796968257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfdtX+AMk0GV0DFugLCQwp2uj2b2EuXXPOZwDXZXvyA=;
        b=y8awT8NIqNf8sKNoKsm416qtV/QIWlbvrX6pUJMSZM0t4nPHOv3jubwZKA7bflSX43
         RdllSmlwnBTppfadVzHclAoInkkmDXVhrT0bd2TzUYMcFrjt9Yxc1KuVabFoZZhZjcq8
         H61AycnwNHvnpzMDx+mBWG/AXjUfPfljiJeNg/qKwemZ8797qn6/HpNd47oq56ayDw5G
         1H9vi14Y2OC1lfhAQpjFFbSkCsBuAh+L+AMv94MfWkNNOznYJ5cOwXArifQaLItX4upm
         Astct1PuGg0ZnSVD8AC6+rOPme577n6e0yyU/G+nSjgR5PNck2GySUy4Nz+Cr+4Qn5oM
         9mbQ==
X-Forwarded-Encrypted: i=1; AL+hErHvl/4JB3T72A4YtDQeCMzvElSJdFvpDH5hkaHTDoIvySAKfAiTkszRHhUXJSJs+Ka+0LfXz+/U5Pxaig8ukb2u3iyd8A==@lists.linux.dev
X-Gm-Message-State: APuU4Z8F6T3tTVQ6YiIpB2URuZE2vpO5eMUPOqPoRW4sgSc4F+zJpU1Y
	M0ybn1yyIvvj+YkCE4HUftLdrDARwZons1kbnZIEXxngvWvz4a0kxJrq
X-Gm-Gg: AZFdTZd5EBFOPSoNjuEbVV8Z90oa4v3HowFvm/i1fHHSfVu0dPSoFx2gKiN5rfMw628
	vrquYTCOgFNpsNKb0hIOjc4tt4UoaYdC5Qd1/abfKL+s9q3RAWFLrg7sKvi40BI/ga41XV2aI5F
	mUXRYu/G53uWBAx52ICFShskyZp1TbF9Ob01c4vjvPuAvd1Ite0VL4e/UPnt3y57fiA3rx49/N+
	dmQ5q4NtAJMXM20qYRnCTVN744c8/XNdbYV1ZDYM+4m29EmUgG2fxD+3X01lDWbonaJeGhYg9B6
	A+LxP4pCefIaaL1VNVEdrqVB9Obc8igrTM8ICif63SnG9NRfWYr3Wy6G2vXG5u8GQ1psB6Y9p5I
	H8gGr8Z8Se4P1Q1Uy1DcZ02rFcwiN0VhvRpxgk0MirXkiEPHf8c92qUSUjPq9p0qik1pScAG3du
	DLWRG01mCzLbQXi+SiY7sDK52QWZDp5azqNE/8Z4j/7N+FXlXX2k0lfH/nnfDJTuM1oEpfHMIFR
	WhQhiPXQWA87udz6al+BeOmK7hD6vkNefXMyeD0b4Y3t+ALT2ixp6wA6Er0yGMZ8Vwx/H+Z+zA7
	EByqdp/nI0JeHQdddhHDsFuRpPCzNstpPm4KHpXrSXYDDMJ/s3Kz69839vJczBx4yLgkOhD0Cs+
	+gJEH0zDqtOabeF9lCKNEEA==
X-Received: by 2002:a05:6000:4a08:b0:48e:bf0:30f with SMTP id ffacd0b85a97d-4d1ea1d6039mr1706371f8f.34.1796363456990;
        Thu, 03 Dec 2026 21:50:56 -0800 (PST)
Received: from Raghu007.. (sgyl-44-b2-v4wan-174108-cust110.vm6.cable.virginm.net. [80.1.81.111])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm3392911f8f.37.2026.12.03.21.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:56 -0800 (PST)
From: Palla Raghunath <raghunathpalla.0209@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	=?UTF-8?q?Micha=C5=82=20Nazarewicz?= <mina86@mina86.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Brigham Campbell <me@brighamcampbell.com>,
	linux-kernel-mentees@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com,
	raghunathpalla.0209@gmail.com
Subject: Re: [PATCH v2] usb: gadget: f_fs: fix use-after-free of ffs_dev in ffs_free_inst()
Date: Fri,  4 Dec 2026 05:50:55 +0000
Message-Id: <20261204055055.42724-1-raghunathpalla.0209@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026120350-conjuror-width-14d5@gregkh>
References: <20261120230711.14330-1-raghunathpalla.0209@gmail.com> <2026120350-conjuror-width-14d5@gregkh>
X-Mailing-List: linux-kernel-mentees@lists.linux.dev
List-Id: <linux-kernel-mentees.lists.linux.dev>
List-Post: <mailto:linux-kernel-mentees@lists.linux.dev>
List-Help: <mailto:linux-kernel-mentees+help@lists.linux.dev>
List-Subscribe: <mailto:linux-kernel-mentees+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-kernel-mentees+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-kernel-mentees+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 11:16:58PM +0100, Greg Kroah-Hartman wrote:
> Isn't this fixed cleaner by:
> 	https://lore.kernel.org/r/20261120210616.2293426-1-shuangpeng.kernel@gmail.com
>
> If not, please resend and explain why that commit does not fix this
> issue.

I don't think it does. They are two different bugs on two different
objects.

Shuangpeng's patch is about struct ffs_data. ffs_func_unbind() drops
its reference with functionfs_unbind() and then still takes
ffs->eps_lock, so the patch moves functionfs_unbind() to the end. It
only changes ffs_func_unbind().

This one is about struct ffs_dev. In the syzbot report the freed object
was allocated in ffs_alloc_inst() and freed from ffs_free_inst():

  Freed by task 17408:
   _ffs_free_dev drivers/usb/gadget/function/f_fs.c:4336 [inline]
   ffs_free_inst+0x233/0x2c0 drivers/usb/gadget/function/f_fs.c:4152

ffs_free_inst() drops ffs_dev_lock between ffs_release_dev() and
_ffs_free_dev(), and the dev is still on ffs_devices in that window. A
mount with the same name can pick it up through ffs_acquire_dev(), and
the umount later writes to the freed dev in ffs_closed().

No gadget bind or unbind is involved. ffs_func_unbind() isn't in the
syzbot report, and my reproducer only races configfs mkdir/rmdir of
the function against mount/umount of functionfs, without ever binding
a UDC. Shuangpeng's patch doesn't touch ffs_free_inst(), so that window
is still there with it applied.

I'll resend v2 with this explanation below the --- line.

thanks,
Raghunath

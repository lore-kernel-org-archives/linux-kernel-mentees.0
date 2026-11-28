Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795891483;
	b=vNWW4sGESwYj4d1ZxsCCXgAfS+gSH5TQThUZWPGHlVKtWQYs68gaibmpNiEgp4ZpJo5h
	 TDgkgEWihM/IBXflhJ10QWOeCk2PZKe339naVrHIomoQeo/mjSMYSoosM4mShih91JU7j
	 KgwBtqbN8YPSFdqRkeof9GLzJ4jUbcsyGtfV6LghrKNASeCizDTopQ8kOwOT7ncHH5amo
	 P7PwopLMac/tfCzBLhmVrlDxW7WU/fY3/4PPyY5wNpYTgl17SXwVl3c+aUp6P9+wgCFWL
	 k7m2ki+9nDrkybSE4tkmQUGhcuBIFBNpLHrzQnE2XDal01blLNK77rA2BK+gAb0LMRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795891483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0mW8neNEAA+rYruHa8oSVmL6R/jULS7vlsuXFmDOZq8=;
	b=WkPg3b+NzKFRSn+RghGk7OqRiSIOGJFW2tvHJiBVsmLTXyit8ie2m24RzLAu7bM6wWLb
	 LCUOpHt31l9GxVwLvhHQrxmJ80cJf8ITyBMJjHl46oK4lGS3Eh7veU5hmCP+hqtJpRblw
	 hDy5n19DvOdRhcDaUQ7KxxGDzASgL1dBXFE9U6uGfffjBWl50y3F/ynP33/lTBQhtMI0Y
	 OAl+vC1baLDlkSmHXTL/aGol3JDjkQ5wY89R6C5oA/GwAMarlIplYykV7OnwaMxFKjz6P
	 /TnTdaaHJG5vW/8cpEUVxLhfFABk4ckhCCuQ4kYwFWkwO7qFZEVvsqX6/zbW1QJYfBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcd3uZ6F;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692C2606A324
	for <linux-kernel-mentees@lists.linux.dev>; Sat, 28 Nov 2026 18:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692C2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcd3uZ6F
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5430f70c827so107864691cf.2
        for <linux-kernel-mentees@lists.linux.dev>; Sat, 28 Nov 2026 10:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795891482; x=1796496282; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mW8neNEAA+rYruHa8oSVmL6R/jULS7vlsuXFmDOZq8=;
        b=jcd3uZ6FNn5oOrHet14zlWe0MOHsHS4UHaT2RSs49Ggv+PtTzhiPN2eqCbD8NT9/KH
         yxNp/mbuknuu2UqiRS9Aw2rOiwYRNNHS3BJRzV9jHLkDSGByvwqQQwsr3iV2qWvUv19S
         aK5vWOQStNMonYcH680bLqu2B5mbXe7yRPvcuXGpCrqEOJdagVvkBUE/wRG0F03Em8rn
         t6XUev9kW5PISH1+OhxBCBxV0G2LDyePCdagbNeFAmW8rpX1ksSEKzPwiCnT8+MIotsC
         piz3RaJgaedGl0rx177JJ10bkVDt+1m+/lcANpTfO+MPxZRD1qw0COKU4vQMBHlzNW3b
         MiXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795891482; x=1796496282;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mW8neNEAA+rYruHa8oSVmL6R/jULS7vlsuXFmDOZq8=;
        b=xOvxDtx588GUIado3CsCQ93LY2zFP/LaoSL8xcTrZg4QI0HDFOt/gaWPudnJt0F1q0
         8IkUBRHWO4JEQQPZZwEy/hFRP7wPZZNcuzLr09pzF0+dTx7EcvIEjFjmXU+yGPmtbt1r
         96LbIA7TgN88Br1tWuhMhRZwL4gaO2S2xq48QVysdPiz1PgnMay6S25aFVaaiu074eJJ
         Qkza3vdSkWgbjt7rpXU/Gy65UZiEH/gbCDxyeVPSMHFYhB4FSYijTbWg6ulwv0e28JU1
         3redlpawfK7k/Cr/TVzVMWvMaNYTyl80edBI9jxH8TGj4fZmovkj/kP3E61QQW10Fl27
         3T2g==
X-Forwarded-Encrypted: i=1; AL+hErFbmv7kwHVdbm0WZ73rAUeM4vvEOkcliQMyOzuh5gk80LOiyNSC8QDWFudUuoiQ8rL454JGvJdMhdFK2T3GHDgNWSx2kA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+QSEoau5m2ELXynzBSwPeualMRJXrA6R7z9ebzIuNu2JOt5TTP
	h9I2oBlOp6AopgWyVOQIPB318ryF1ORhlxvpwzctKUA97RYpD+PCWjPL1GoXP//4+z0=
X-Gm-Gg: AZFdTZfN3yZP8SIm/7zDR4+s0o68wh85D5P+HyrJSnc+WUDxzdpLqNftrSPMfFRq2z8
	SvYTmCD0Y5dAiOdEafDH9d3NPnmDxro7ah2xG8rC2UWqIWyo4qRT73j+K9p8h7779D9TwNDsZXp
	v+hRd+tUk/lUKvwhb9XDRTaxwqkddsJhlkSWztmcEY/kSGkPo69MEpOLAGcM/nzF5fhVWGtjl5P
	SFQ3vUBrh/FvhFrw52DTAYwK/6gBlusMSFMSnjg2LpKgtujnnyzaj65RYtZgU7qyTGgiOT08LuW
	IuQZUo78NHxI4HpEI0cbfreTmShHiiR8bdKQXDagLyk/uLkyhZFom/6UGWixpjbZbyLrIy9FMSK
	s4f5MqaQUl9Ntr8RSzOPY5mPz+bBkHyM6NUraikXhOBINXHARUTBkWKe64ObdWSrpeFyr/fZdxg
	8ogRDeIRZ+ditDP59m+dKrPT9pXiQnK4/RLjVRExdYRLwVascFJzpWAAmk3nCP5RZdmIsLsn7Ok
	jB11GihQTzmE2RPAJVv9BR5sn66TjaJGbokEP2KEG/li+06F0UMKDJZMzHk6lluD3PYk6OiVfsL
	NoLmMUze1r0Tk7MY/AzuOC7+VXT1wmj7bLN2
X-Received: by 2002:a05:622a:2283:b0:535:1b18:202 with SMTP id d75a77b69052e-55d769ea03cmr524704221cf.16.1795891482424;
        Sat, 28 Nov 2026 10:44:42 -0800 (PST)
Received: from localhost ([2600:4808:5693:8201:394e:8b9f:994c:b59f])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm238521611cf.26.2026.11.28.10.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:44:41 -0800 (PST)
Date: Sat, 28 Nov 2026 13:44:37 -0500
From: Marco Chen <marcochen.dev@gmail.com>
To: David Kahurani <k.kahurani@gmail.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	Hartmut Knaack <knaack.h@gmx.de>, Linus Walleij <linusw@kernel.org>, linux-iio@vger.kernel.org, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-kernel-mentees@lists.linux.dev
Subject: Re: [PATCH 0/2] tools: iio: iio_generic_buffer: fix exit status
Message-ID: <awsbrFOr2w8VF9Ml@xiaolong>
References: <20261127085722.126797-1-marcochen.dev@gmail.com>
 <20261127113640.215803-1-kapoorarnav43@gmail.com>
 <CAAZOf24WuvdmyvpAhZsxafTiscSnjvW8Rt0fZjK9QHkfK8PN9Q@mail.gmail.com>
X-Mailing-List: linux-kernel-mentees@lists.linux.dev
List-Id: <linux-kernel-mentees.lists.linux.dev>
List-Post: <mailto:linux-kernel-mentees@lists.linux.dev>
List-Help: <mailto:linux-kernel-mentees+help@lists.linux.dev>
List-Subscribe: <mailto:linux-kernel-mentees+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-kernel-mentees+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-kernel-mentees+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAAZOf24WuvdmyvpAhZsxafTiscSnjvW8Rt0fZjK9QHkfK8PN9Q@mail.gmail.com>

On Fri, Nov 27, 2026 at 02:59:37PM +0300, David Kahurani wrote:
> On Fri, Nov 27, 2026, 14:39 Arnav Kapoor <kapoorarnav43@gmail.com> wrote:
> 
> > The reason you get that far as non-root, though, is that
> > enable_disable_all_channels() ignores failed writes: it stores the
> > write_sysfs_int() result in ret, only prints a message, and always
> > returns 0 (the ret = -ENOENT at the top is never used either). So the
> > "Failed to enable all channels" check in main() can't fire for a write
> > failure. Returning the error from there, as a separate patch, would
> > make the non-root case fail earlier with -EACCES. Your 2/2 is still
> > useful as a safety net.
> >
> 
> Not sure about this... But, in a write and possibly read attempt a return
> code of zero means no operation was performed. That end of file(EOF), zero
> bytes written, zero bytes read etc

Thank you Arnav for the review, and thank you David for bringing up your
point on the return code of zero.

For this series though, I did not change how write_sysfs_int() reports
its return value. The value this series changes is only the process's
exit status, where 0 indicates success. That is a different convention 
from the number of bytes written from the return code of a read or write
attempt.

Returning the write error from enable_disable_all_channels(), as Arnav
suggested, would be a good solution to make the non-root case fail
earlier with -EACCES. But, as Arnav said, I think that would belong in a
separate patch.

Thank you both, again.

Marco

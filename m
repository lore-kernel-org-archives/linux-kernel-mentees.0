Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363629;
	b=5F6A+rqeSRsR4/VhP33YuHW+3NKPamq84KRFgu0MgrhDK0y9DBUXqj00IY5jBvFqJFs8
	 B5fSszJF7IH7GgJwYudSFyX6ETQaFXdM48VUg+TdKqIpAC/In9yF8D+RZ+g80AaqtPdcu
	 WZHMRZDrN264ozw1s6dNoDRJE9NdIuE669Q/bH9WkNhVY1NlMbMFVDTuzzq4b0yTL/gUc
	 f6OdJUIX/Aq56Il+AlhCy/YNZycUXg4T7T2PONdPqKmwsoBWHZUzmNfbHZuZd56KtSAcJ
	 aHugggRhSQ5Nz76Q6tYV8PJPxHISIVnwP89MmEako85flpnId566e8wtj5aMrEXjGZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1JsTnQMUgAh4Ljc6otKG0IBmdfXMkZGS2WFe1QAxbIE=;
	b=Hr+UQPIA/ILEb+7ngkJs8e2lX94o6SbKTz2UiHDNwyhAFKFnveFEpST9NnxVpQ0oMK6O
	 GHswQeau834h8JXwVJXQG8xCtAgZdcd1cn7nRwnRJv4huvxjKyfxNzm1sCHq4n6EwUCIM
	 HZSu3CJdDAGB2CcMYQlPZFPQMOOLrnCGljmhIIplFRmxb8fb3paYQabaH2BPq0m3VsTXs
	 5SvZs1tTlm8/sEYGCNPFLcb0egRWWyLjL9FXT6o4vhG2+ZTEmWyoonkLFpbc+FGKmxHg9
	 W+ZHEFpdNEJw7/OJ1IpDUYN4wf39AhmtIPOiM1eO1VIW5t12JC6guOUaO1y5t12LC2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqAepoTf;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCFA606A686
	for <linux-kernel-mentees@lists.linux.dev>; Fri,  4 Dec 2026 05:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DCFA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqAepoTf
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so304600f8f.2
        for <linux-kernel-mentees@lists.linux.dev>; Thu, 03 Dec 2026 21:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363627; x=1796968427; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1JsTnQMUgAh4Ljc6otKG0IBmdfXMkZGS2WFe1QAxbIE=;
        b=HqAepoTfmuYusjxn/4ovPjtKDsqyvt9vXBD//ydJ5HexTgdF47KLp/4KkrE1F+L3Xb
         kWfbqr9Iie6RCe7UMrKKI8K7Vo1j4QBOxHOaLVO0kiw+mDKs5FQ8HT0UieM02Esnft4Y
         8EgCmhMxAsQBIhSo92lNvHFWnpyuWpDzEqGHcs/udWfbkcYMzF8yhhmlnTv3pUQ265F6
         BA8521pEe/eeUzlVte6FhvoRJvT3Dlp7xz8w4YSz0FR6nWUbfZQ+T43ajH/RHYss/8TI
         XApE8DUt9ih1lLPq0Xdl62bVraJzqb2oCOnT16VyXuzhDL1hBZwXgCrlF0NRFofwi36R
         oTOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363627; x=1796968427;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1JsTnQMUgAh4Ljc6otKG0IBmdfXMkZGS2WFe1QAxbIE=;
        b=G+HDCDzjXLVzBmQpOOITLLjg5j2GDisyz34YOx209Y3fwBggFltwq5qBcRTH5QWCWv
         k7VdEyBxZtLpnJQDN0aPkh4jYEE/N4SHjFj6wo18axV9byfNRZeThGZbcviUm6uYmnpM
         ZNYaFsABWX0PLQgB+0iv/CiMx7rQz1/AuXLd+gK8mC/HOW0+4eKdILMJDYOhDSoK+DLv
         FLPAYyGsfhMFsFGumecilSdwYSGAdBrlBi7THt3wTCZXszFv5gLuUp1CO2CddCiQweKF
         q/r4QSyQyVk2kekke9/dcyT0ta+IsAIvGz1Ia96Ohz0obl4IpY4VvSNhW5e7dTlpRLA/
         E4LA==
X-Forwarded-Encrypted: i=1; AL+hErEV3oTdoLfiH8a6gXcw0DBlQosIPlfidqrDdqW4fVWXElKz6waG/rCLiJOACKv7B9+/cFWeUY5yf+RqY0+vh9Q4cftIeA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+XAS/+YCHgNgrNSLKQb8vvr/u1CWtjueFZQPgWcuBRrCImntIC
	Q5hVGdt/2gIvChbLPTaEDIswoPpaOREpqRBSSkkTxhX+AFPU9L0lBK8gD9OLCiIQB6I=
X-Gm-Gg: AZFdTZciM3D8m+NyY+0J13Su1PHkd/OKy48DvyB5largyioHXrLmwqw8qgNBReYA21T
	mZr3dSj4hZdeCAqdZggRR7TsLQdhIVll8Twg9WmjiaS5aRQk1cZpprZ5gd/qN/0Ii/a4WjpHMgK
	xTdzkBPZKzDL1LirkolPXYzKQ1Ky4S0okbyNtK5K35E+7zipWjB48omzx4fO0yVJY24c6woXm4E
	Wzys9r1Z0Kur0URXf3XxKBdiRLtl3owTZgXX8u9htMZ9fKvW2nwRNCVudhrOeUEns3KbNUAfx3Q
	y9xgYgN+B/uAn1P6ocaR/2pBVLvUPYvtdSrq0D0IV0PXmnxih1U8sZ7foHOmqesVSRS+PCy2PoT
	MzUhaT7jDiczGM6JRN8mp3qPFiUs2GwXpxT/+xmHf7ITypsncqPsNCJdeS1rVVHMDHCGr++jak/
	lnrY77XepFTMgJe5Tap8npxjIQIRO95hIUfOnllTasavghqivYGx7zXIKyumJ8UgY8e6c4+8jEe
	znA4Fv32AsdOt9sZcVLFSwvJoyCBYWkhFCiGt3UvF/bvz7XRFokuqrhrPiwHX6H12dLV6RSiqtt
	cdALEg0WQnYL5DBIXyVmB2gWYTOB7RnbTjGi6rJrE6OXasoodF6XF7BbDtGj3sB0LIueW3yaOTo
	AjSgmsrCZsb9amhgL/gGo2SI=
X-Received: by 2002:a05:600c:3113:b0:4bb:5e6b:49e with SMTP id 5b1f17b1804b1-4bbeb87716bmr14325345e9.6.1796363627291;
        Thu, 03 Dec 2026 21:53:47 -0800 (PST)
Received: from Raghu007.. (sgyl-44-b2-v4wan-174108-cust110.vm6.cable.virginm.net. [80.1.81.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm142431965e9.2.2026.12.03.21.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:53:47 -0800 (PST)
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
Subject: [PATCH RESEND v2] usb: gadget: f_fs: fix use-after-free of ffs_dev in ffs_free_inst()
Date: Fri,  4 Dec 2026 05:53:46 +0000
Message-Id: <20261204055346.42890-1-raghunathpalla.0209@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When a function instance is removed through configfs, ffs_free_inst()
first calls ffs_release_dev(), which takes ffs_dev_lock, detaches the
dev from its mount and drops the lock again. Only then does it retake
the lock and free the dev with _ffs_free_dev().

Between those two steps the dev is still on the ffs_devices list. If
someone mounts functionfs with the same instance name right then,
ffs_acquire_dev() finds the dev, marks it mounted and points the new
ffs_data at it. The dev is freed a moment later, and when that mount
is torn down, ffs_closed() writes to freed memory. syzbot hit this:

  BUG: KASAN: slab-use-after-free in ffs_closed drivers/usb/gadget/function/f_fs.c:4427 [inline]
  BUG: KASAN: slab-use-after-free in ffs_data_clear+0x543/0x5b0 drivers/usb/gadget/function/f_fs.c:2305
  Write of size 1 at addr ffff8880237b1e4a by task syz-executor/11910
  Call Trace:
   ffs_closed drivers/usb/gadget/function/f_fs.c:4427 [inline]
   ffs_data_clear+0x543/0x5b0 drivers/usb/gadget/function/f_fs.c:2305
   ffs_data_reset drivers/usb/gadget/function/f_fs.c:2336 [inline]
   ffs_fs_kill_sb+0x84/0x370 drivers/usb/gadget/function/f_fs.c:2180
   deactivate_locked_super+0xbe/0x110 fs/super.c:586
   cleanup_mnt+0x3d3/0x460 fs/namespace.c:1329
  ...
  Freed by task 17408:
   kfree+0x1c5/0x650 mm/slub.c:6923
   _ffs_free_dev drivers/usb/gadget/function/f_fs.c:4336 [inline]
   ffs_free_inst+0x233/0x2c0 drivers/usb/gadget/function/f_fs.c:4152
   usb_put_function_instance+0x95/0xc0 drivers/usb/gadget/functions.c:77
   config_item_release+0x13a/0x2d0 fs/configfs/item.c:137
   configfs_rmdir+0x885/0x950 fs/configfs/dir.c:1580

Fix it by doing the release and the free while holding the lock once.
To allow that, move the body of ffs_release_dev() into a new
_ffs_release_dev() that expects ffs_lock to be held already, annotated
with __must_hold() so the compiler can check that, and keep
ffs_release_dev() as a wrapper for ffs_data_put(). A racing mount now
either gets the dev before ffs_free_inst() runs, in which case the
release clears its pointer, or doesn't find the dev at all.

I was able to reproduce this in QEMU with a small program that keeps
creating and removing an ffs function directory in configfs while a
second thread mounts and unmounts functionfs with the same name. On an
unpatched kernel it hit the same KASAN report within about ten
minutes. With this patch applied, the same program ran for 30 minutes
without any problem.

Fixes: ecfbd7b9054b ("usb: gadget: f_fs: Fix setting of device and driver data cross-references")
Cc: stable@vger.kernel.org
Reported-by: syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6227549bd2c8a1ec8ba0
Acked-by: Michał Nazarewicz <mina86@mina86.com>
Signed-off-by: Palla Raghunath <raghunathpalla.0209@gmail.com>
---
RESEND v2: no code change. Greg asked whether Shuangpeng Bai's patch
"usb: gadget: f_fs: fix use-after-free in ffs_func_unbind" [1] already
fixes this. It doesn't. That patch is about struct ffs_data being used
after functionfs_unbind() in ffs_func_unbind(). This one is about
struct ffs_dev: syzbot's report shows the object allocated in
ffs_alloc_inst() and freed by _ffs_free_dev() from ffs_free_inst(),
and the race is in the window where ffs_free_inst() drops ffs_dev_lock
while the dev is still on ffs_devices. No gadget bind or unbind is
involved. ffs_func_unbind() isn't in the report, and my reproducer only
races configfs mkdir/rmdir against mount/umount without binding a UDC.
The other patch doesn't touch ffs_free_inst(), so the window stays.

[1] https://lore.kernel.org/r/20261120210616.2293426-1-shuangpeng.kernel@gmail.com

v2:
 - Annotate _ffs_release_dev() with __must_hold(&ffs_lock) so the
   locking rule is checked by the compiler (Greg)
 - Fix the comment to name ffs_lock, the actual mutex
 - Add Michał's Acked-by

v1: https://lore.kernel.org/all/20261006204202.59604-1-raghunathpalla.0209@gmail.com/

 drivers/usb/gadget/function/f_fs.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index c64a268e98a4..996fa0767de2 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -288,6 +288,8 @@ static struct ffs_dev *_ffs_find_dev(const char *name);
 static struct ffs_dev *_ffs_alloc_dev(void);
 static void _ffs_free_dev(struct ffs_dev *dev);
 static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data);
+static void _ffs_release_dev(struct ffs_dev *ffs_dev)
+	__must_hold(&ffs_lock);
 static void ffs_release_dev(struct ffs_dev *ffs_dev);
 static int ffs_ready(struct ffs_data *ffs);
 static void ffs_closed(struct ffs_data *ffs);
@@ -4147,8 +4149,8 @@ static void ffs_free_inst(struct usb_function_instance *f)
 	struct f_fs_opts *opts;
 
 	opts = to_f_fs_opts(f);
-	ffs_release_dev(opts->dev);
 	ffs_dev_lock();
+	_ffs_release_dev(opts->dev);
 	_ffs_free_dev(opts->dev);
 	ffs_dev_unlock();
 	kfree(opts);
@@ -4363,10 +4365,12 @@ static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data)
 	return ret;
 }
 
-static void ffs_release_dev(struct ffs_dev *ffs_dev)
+/*
+ * Same as ffs_release_dev(), for callers that already hold ffs_lock.
+ */
+static void _ffs_release_dev(struct ffs_dev *ffs_dev)
+	__must_hold(&ffs_lock)
 {
-	ffs_dev_lock();
-
 	if (ffs_dev && ffs_dev->mounted) {
 		ffs_dev->mounted = false;
 		if (ffs_dev->ffs_data) {
@@ -4377,7 +4381,12 @@ static void ffs_release_dev(struct ffs_dev *ffs_dev)
 		if (ffs_dev->ffs_release_dev_callback)
 			ffs_dev->ffs_release_dev_callback(ffs_dev);
 	}
+}
 
+static void ffs_release_dev(struct ffs_dev *ffs_dev)
+{
+	ffs_dev_lock();
+	_ffs_release_dev(ffs_dev);
 	ffs_dev_unlock();
 }
 
-- 
2.34.1


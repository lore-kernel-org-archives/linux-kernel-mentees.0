Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270042;
	b=BVKns++4ca85zzIGVxgBw7fiXikwn88H1/xLxkCVQ4D8DOi7KaIh4k78FltggCNItA37
	 NZxvbvnVHtZuKSBRgh5scQWFMKiZxchOSCNnvZ69GV+QA8RzFTyXKnOrDRInm7GmrnNW7
	 8Lr5etmaqBvdv07isI/LrZvXuROQhFrlTcRj/VRa37hYgxObp8o8oHHAjXOa1/bsPmQES
	 xFta6En95AtquAYt4+QnXPQwasrcalvXvBXjykpj+kUkMyiayPcjdjFynHAheJLEUczY8
	 zdO6w4lg4TQi9L2sZSHGEs1mGdAcugS/E1vdN+oRrGJCc0OzFQ1Ji/zQCwzrYDTzYEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
	b=YFAUV+q7vsAFyhGT/ps/lneqEaeE19qWKQR2t7lg4dJ2Xjyn55kQuVXUx/A/bha/GN5i
	 SUhq25ynbTEtbCaxw9z/X1cXZwSk9BByGJaHQagvszAbMZdVNDB/yJuBbhA0nWq3N8Y4H
	 oDMNF3nw33Q9dy93qgfzWeNw6qrf7Cag6fnMSQIszdjYOOxeHWwnyi9r/ApQSrWEio0Ld
	 Du5TVhIbJemCy9CU2W8g/WMwa9/64993MznuYeHuMbgNa1pRKwOk+wAGBYyCv2tmrg6FW
	 LSVd0vbV8qFRRo+SZzgRWsFokefFWStF3I8viA7I/ea97xHWMRuoSzidAgteBZhQ+6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+Yji3nG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012ED606A31D
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 17:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+Yji3nG
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4d3dc583029so2055203fac.0
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 09:40:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797270041; cv=none;
        d=google.com; s=arc-20260327;
        b=sxNsL0RSlwFuNpMNQVibYTgk78QvE6Rz4XDN+n/au+N/cqXJb6OJ7ZQXTNPOT3Jn3u
         XoMszHjYlhcxYzjscQuF3acCu4vJqi/SL9uNZ+idaeZUqv3qFTt2RSDnT0eH27TniSey
         OADbPSaav5WD2MGaNeBfEX9Ebg1DNvhO7E06tPbqAgr+/noMccpODfzM0VuMK5FfkLHa
         jNCKWtWxN9CznfpPGcD75MIVoK+sGGqpiUC39BpkwwM5KkJkVlkL+TpjarzyGs2opt/i
         ppKWADJcyyPS1Q0MQhgnYgyMBzHwa2w96oeTuSY8ddAA332sn2Fx8cwvXHw7gAxlv8EQ
         tbSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
        fh=JCebYMOiVGfpK4XiDqmiW796cPVTyvRhjYrFSqDJA0Q=;
        b=qIv+vsawIldyiTjdBJTMll1SXKgbPRxhqdJmwxeB8bU8KLrDD8nMzyCwjCcYO5C3rz
         WezGyoUHvdqlEJQefqBgBcF0pTjepA984p+WtI3w9+9Yk88r49jEdRadFG1S43g/nb7B
         xTVjb4p9TOeeWN73QgWJ/eI1c3MFRkfnVSUW9orXwmRqp5pefXrPPuNV9aqn/221ik4n
         ZRxY+qv/XO9dLNHW2mH7k8YpJSiantNEXTDH9/bP9xRpsVP8KoJRq2ktobvroARQwX3X
         MigOpmc0leTmAw/x/TT1/sjFLsnyccV8PmthxouZfN0O93Ye01EYUbPhD3zBOEC1qnZN
         Cqeg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270041; x=1797874841; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
        b=P+Yji3nGebIlzR0ZCvNFYqjeNLQmOWgZ1ag4Q7bA9QDfgH5/TOTIdBn1/UqLvJtxV1
         gw89NR++HVKGtFYbSzoiwAYWkK81z0HV8MIrzpNNGZ/G/eFwdyJnb64yAn4LDaoG31r4
         JaguH7HjBOTAFBaHHmwAsPcbyXTCSd8hqZh+TYhIwgpw2nA9WDkBp5yN8fMlQXlW1oOJ
         a85EEO7c+2BX+HtUEW71FPy0G5gb3Ucfa8NvLb4ZNQtu6LFwxkVx80X8CD0NnSI7ykKJ
         EU1zVgBkH/+7zN8x6E2vhoXrLEePAYWihCyQ2yD8Bxu/BVB04HXGvgQn6QZ+QO50uMyO
         rKFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270041; x=1797874841;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
        b=j7c1ypqaJ/gqWAdQ5YX1zRloEM1V+OxFWkjmLfe6xszBbat78QDoBx1dqRLhzaDFno
         r/PDzAvhCBUqdEBwrMttvauhy9TW8OohIOMxKNPDxV9KyxU5NRXQ2eae9POWgSjNmVOt
         EqsCMaHxaS+Uf5oeE2+PDc/y0f7tJCC7USVD+GbEPThZye2X6Y7YBB/3ljKXJwji5iQ/
         ZKAFp7Gt4AhtBT8luWOztfnvKrdv/Zv7L4BKdSnx8D2Vl1CYJRXUDtIlxGFZMZk/Ajvv
         XzhGy60CTU0ecIjaK4Vx7gwPf+ZBaZwSw54MER7qEDCt726McvefdQ6YlScGgDyQagPs
         Avbw==
X-Forwarded-Encrypted: i=1; AL+hErHyBUUEtH44yXGi+2NIqNjq9rYXmf9H3Z5LiFPmeLsdXzMID6C0yhQc4zoueCCD25tZcML92oKJzsi9kZbTfa17DpARLA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG5AeOd+xvx89ftne0DtK2m2fdebcr9/sqQIUhJcIXaq107nquc
	7HKG9ZKgGtK6q2HUJt938nZU8puGLQpqkHUi/SkR3g3xsllaGwHbanghIZjhzlVliFGb09OjLYg
	hScVy+IUC3PhU91mjFs/lI1M2qtovJAU=
X-Gm-Gg: AZFdTZev6g4WZCBplr3msQGgnQcqokOZvTvkhVcu9zORUBgftM0KUemZxH7vGIxrKVn
	l/QY4PHuHds5bwxKTgC1zUCm6sy0TOpVdMI1D1k5c0rP7JY643+KO8zPfYs8tCEOxyi6lSikpG9
	FRADAcQ1cDS6zKAdxlPgISUiUXcXMOLrhLc7e/FJoR5/1b3vXDk8jbPZ+0xjjLYH4eQg8yOzFMP
	1+qrsEfx1ZSyC4IKiRAtfAQTyASi2YTD03KK2WOjjZG17Lcq/6icGH+4mXNsO/+T6Ps7S0GlSkN
	y/f5+qAWFfhRZTUI7Z91rDJo/VbtE7rIRxNqcCYyHr18c3PUzapjGMvLv/COw9v1RpgRd8X1wAj
	4ZGYIJl1xAz/Bbed5GZigkL5cQCOi/jjQDJMxbbAE7i8yuASkkGd8+7D7lupgG4LCVF5SRIRyE6
	mIFqrN+KoE/XWbp+R5Y3yxd2wtIxF4+6U2tNZ5X23GGf99iA8dgkXsApDBhN2utUVLMelDXGC73
	OE=
X-Received: by 2002:a05:6870:506c:b0:4a7:2473:8688 with SMTP id
 586e51a60fabf-4feee081d2amr6046848fac.5.1797270040815; Mon, 14 Dec 2026
 09:40:40 -0800 (PST)
X-Mailing-List: linux-kernel-mentees@lists.linux.dev
List-Id: <linux-kernel-mentees.lists.linux.dev>
List-Post: <mailto:linux-kernel-mentees@lists.linux.dev>
List-Help: <mailto:linux-kernel-mentees+help@lists.linux.dev>
List-Subscribe: <mailto:linux-kernel-mentees+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-kernel-mentees+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-kernel-mentees+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214165241.150150-1-megia.oscar@gmail.com> <20261214165241.150150-2-megia.oscar@gmail.com>
In-Reply-To: <20261214165241.150150-2-megia.oscar@gmail.com>
From: Luke50 <k.kahurani@gmail.com>
Date: Mon, 14 Dec 2026 20:40:23 +0300
X-Gm-Features: Aa3M54pge1w6tO4It9pYucEudIPlVCJVQROSfcEGficxKDrDjYy6ZAR1I0Q2Q8A
Message-ID: <CAAZOf252=2c6raLveVyn_aZ9g0gYzOrA_NNS2BiR68irxZ0tJw@mail.gmail.com>
Subject: Re: [PATCH 1/1] drm/qxl: ping the host from a delayed work while
 release fences are pending
To: =?UTF-8?B?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	virtualization@lists.linux.dev, spice-devel@lists.freedesktop.org, 
	linux-kernel-mentees@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Alright guys, I hope you're witnessing this with your own TWO eyes.

Gemini (from Google) is actively trying to fraudulently identify as Claude.


On Mon, Dec 14, 2026 at 7:55=E2=80=AFPM =C3=93scar Meg=C3=ADa L=C3=B3pez <m=
egia.oscar@gmail.com> wrote:
>
> QXL is a paravirtual display device: the guest queues drawing commands an=
d
> waits on "release" records (dma_fences) that the host ticks when the work
> is done.  The host drains the rings only while a display client is
> attached; on an unattended VM it stops processing commands, the releases
> are never completed and every wait on them eventually times out:
>
>   [TTM] Buffer eviction failed
>
> Heavy console/X output fills video memory and keeps the guest waiting on
> those releases, freezing the display; at shutdown the same wait has no
> timeout and hangs systemd in D state.
>
> Since commit 5a838e5d5825 ("drm/qxl: simplify qxl_fence_wait") the only
> kick the host gets is a single QXL_IO_NOTIFY_OOM issued when a waiter
> first enters qxl_fence_wait(), and it is never re-issued because no
> release ever completes to wake the wait queue.
>
> Do what other dma_fence implementations do: have a fallback timer that is
> started as soon as the fence is created and, when it expires, pings the
> host periodically.  A per-device delayed work is armed when a release
> fence is created; every time it expires with releases still outstanding i=
t
> notifies the host (QXL_IO_NOTIFY_OOM) and queues garbage collection --
> with flush=3Dfalse, exactly like the interrupt handler, so it cannot
> deadlock against the console owner and the worker pool (CVE-2024-36944)
> -- and rearms itself.  Once all releases complete, the work stops on its
> own.
>
> The work runs on a small dedicated ordered workqueue: system_wq is
> deprecated for driver use in recent kernels ("work func ... enqueued on
> deprecated workqueue"), and the ping must keep firing on schedule even
> when the system workqueues are saturated -- a stuck console must not
> starve the very mechanism that unstucks it.  If the allocation fails we
> fall back to system_dfl_wq.
>
> Also move the one-shot qxl_io_notify_oom() out of the wait_event
> condition: the condition is evaluated under the release_event waitqueue
> spinlock, and doing an outb there means a stalled host wedges that lock
> and with it every qxl_fence_wait() waiter.  The periodic ping lives in
> the delayed work; qxl_fence_wait() semantics are otherwise unchanged
> (including MAX_SCHEDULE_TIMEOUT waits).
>
> Fixes: 5a838e5d5825 ("drm/qxl: simplify qxl_fence_wait")
> Cc: stable@vger.kernel.org
> Signed-off-by: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>
> ---
>  drivers/gpu/drm/qxl/qxl_drv.c     |  2 +
>  drivers/gpu/drm/qxl/qxl_drv.h     |  4 ++
>  drivers/gpu/drm/qxl/qxl_kms.c     |  6 +++
>  drivers/gpu/drm/qxl/qxl_release.c | 61 +++++++++++++++++++++++++++++--
>  4 files changed, 70 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/qxl/qxl_drv.c b/drivers/gpu/drm/qxl/qxl_drv.=
c
> index 97df9d3d6957..f1df6ae41ea8 100644
> --- a/drivers/gpu/drm/qxl/qxl_drv.c
> +++ b/drivers/gpu/drm/qxl/qxl_drv.c
> @@ -181,6 +181,8 @@ static int qxl_drm_freeze(struct drm_device *dev)
>         struct qxl_device *qdev =3D to_qxl(dev);
>         int ret;
>
> +       cancel_delayed_work_sync(&qdev->fence_ping_work);
> +
>         ret =3D drm_mode_config_helper_suspend(dev);
>         if (ret)
>                 return ret;
> diff --git a/drivers/gpu/drm/qxl/qxl_drv.h b/drivers/gpu/drm/qxl/qxl_drv.=
h
> index cc02b5f10ad9..6ab46018f136 100644
> --- a/drivers/gpu/drm/qxl/qxl_drv.h
> +++ b/drivers/gpu/drm/qxl/qxl_drv.h
> @@ -248,6 +248,9 @@ struct qxl_device {
>
>         struct work_struct gc_work;
>
> +       struct delayed_work fence_ping_work;
> +       struct workqueue_struct *fence_ping_wq;
> +
>         struct drm_property *hotplug_mode_update_property;
>         int monitors_config_width;
>         int monitors_config_height;
> @@ -405,6 +408,7 @@ struct qxl_release *qxl_release_from_id_locked(struct=
 qxl_device *qdev,
>
>  bool qxl_queue_garbage_collect(struct qxl_device *qdev, bool flush);
>  int qxl_garbage_collect(struct qxl_device *qdev);
> +void qxl_release_ping_init(struct qxl_device *qdev);
>
>  /* debugfs */
>
> diff --git a/drivers/gpu/drm/qxl/qxl_kms.c b/drivers/gpu/drm/qxl/qxl_kms.=
c
> index 461b7ab9ad5c..a6431c4b56c9 100644
> --- a/drivers/gpu/drm/qxl/qxl_kms.c
> +++ b/drivers/gpu/drm/qxl/qxl_kms.c
> @@ -260,6 +260,8 @@ int qxl_device_init(struct qxl_device *qdev,
>
>         INIT_WORK(&qdev->gc_work, qxl_gc_work);
>
> +       qxl_release_ping_init(qdev);
> +
>         return 0;
>
>  release_ring_free:
> @@ -289,6 +291,10 @@ void qxl_device_fini(struct qxl_device *qdev)
>         if (!qdev->gc_work.func)
>                 return;
>
> +       cancel_delayed_work_sync(&qdev->fence_ping_work);
> +       if (qdev->fence_ping_wq)
> +               destroy_workqueue(qdev->fence_ping_wq);
> +
>         for (cur_idx =3D 0; cur_idx < 3; cur_idx++) {
>                 if (!qdev->current_release_bo[cur_idx])
>                         continue;
> diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_=
release.c
> index 06979d0e8a9f..a21f696bf87b 100644
> --- a/drivers/gpu/drm/qxl/qxl_release.c
> +++ b/drivers/gpu/drm/qxl/qxl_release.c
> @@ -21,6 +21,7 @@
>   */
>
>  #include <linux/delay.h>
> +#include <linux/jiffies.h>
>
>  #include <drm/drm_print.h>
>
> @@ -56,6 +57,51 @@ static const char *qxl_get_timeline_name(struct dma_fe=
nce *fence)
>         return "release";
>  }
>
> +/*
> + * The host (QEMU/SPICE) drains the QXL rings only while a display clien=
t
> + * is attached to the VM.  On an unattended VM it stops processing
> + * commands, so releases are never completed and every fence wait
> + * eventually times out with "[TTM] Buffer eviction failed".  Ping the
> + * host periodically while release fences are pending so it keeps draini=
ng
> + * the rings and completing them.
> + */
> +static void qxl_release_ping_queue(struct qxl_device *qdev)
> +{
> +       struct workqueue_struct *wq =3D qdev->fence_ping_wq ?: system_dfl=
_wq;
> +
> +       mod_delayed_work(wq, &qdev->fence_ping_work,
> +                                       msecs_to_jiffies(100));
> +}
> +
> +static void qxl_fence_ping_work(struct work_struct *work)
> +{
> +       struct qxl_device *qdev =3D container_of(to_delayed_work(work),
> +                          struct qxl_device, fence_ping_work);
> +
> +       if (!atomic_read(&qdev->release_count))
> +               return;
> +
> +       /*
> +        * Kick the host so it processes the rings and completes releases=
,
> +        * and queue garbage collection to free them and signal the fence=
s.
> +        *
> +        * The GC work is queued with flush=3Dfalse on purpose: flushing =
here
> +        * could deadlock against the console owner and the worker pool
> +        * (see CVE-2024-36944).  This matches what the interrupt handler
> +        * already does.
> +        */
> +       qxl_io_notify_oom(qdev);
> +       qxl_queue_garbage_collect(qdev, false);
> +
> +       qxl_release_ping_queue(qdev);
> +}
> +
> +void qxl_release_ping_init(struct qxl_device *qdev)
> +{
> +       qdev->fence_ping_wq =3D alloc_ordered_workqueue("qxl-fence-ping",=
 0);
> +       INIT_DELAYED_WORK(&qdev->fence_ping_work, qxl_fence_ping_work);
> +}
> +
>  static long qxl_fence_wait(struct dma_fence *fence, bool intr,
>                            signed long timeout)
>  {
> @@ -65,10 +111,17 @@ static long qxl_fence_wait(struct dma_fence *fence, =
bool intr,
>         qdev =3D container_of(fence->extern_lock, struct qxl_device,
>                             release_lock);
>
> +       /*
> +        * Notify the host before waiting, outside any lock: the conditio=
n
> +        * is evaluated under the release_event waitqueue lock with
> +        * interrupts disabled, and an outb to a wedged host must not hap=
pen
> +        * there.
> +        */
> +       qxl_io_notify_oom(qdev);
> +
>         if (!wait_event_timeout(qdev->release_event,
> -                               (dma_fence_is_signaled(fence) ||
> -                                (qxl_io_notify_oom(qdev), 0)),
> -                               timeout))
> +                                                       dma_fence_is_sign=
aled(fence),
> +                                                       timeout))
>                 return 0;
>
>         cur =3D jiffies;
> @@ -433,6 +486,8 @@ void qxl_release_fence_buffer_objects(struct qxl_rele=
ase *release)
>                        release->id | 0xf0000000, release->base.seqno);
>         trace_dma_fence_emit(&release->base);
>
> +       qxl_release_ping_queue(qdev);
> +
>         list_for_each_entry(entry, &release->bos, list) {
>                 bo =3D entry->bo;
>
> --
> 2.56.1
>
>

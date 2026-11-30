Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796056729;
	b=ZBwle11/sgUP6g7GfQUkfzYSEYxhbxkgNxm7Uvf8SZamyUJi0xRNsuT2hK7IuNWuFiU9
	 LYJs1rk11YEWE5jI1tikc9R2oYewoBSt9A6wht3+mgoMPeKdISDhuHBv76K0NB9tQIf2u
	 noJY9+iS7fZJo+veEVUQRUgDL1oT5hWnUICoslWTF8v3d+W+fI0wJCx6lHyFwCcJ3GQOM
	 1dosYJn9g2mgAiEq9HOU3qRlAnIVBg/6egSuAz7W+oEWxcE9QDgugGweNQbfE2aai2qDS
	 Mvq3NpcHjS8cY1Ai6NzWrgthsYQdkExjpikqp2UMgu0bkXnKb0nQKk6ggOC+mc0SzXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
	b=4/xOdibXeX+MS3V1pykRv0RWCOsw+PIO4vLncL+OCFBYQQ9JmNobcpPsioC65G6kFTMI
	 OqHIBrjkwkUGLmaKUXJzxY6hV8S5G6WGjrZWEjaRgLlRCmPR9Yocf55G9gNYPXls9GyxO
	 LrnapKFO1ZJNDDd6VlTGb/0Ic3wgOcKk9u4JFf43gesuirCS6F5q/878Lf2KDLZUF4G6o
	 W3Pm00vUqQ//6Kv9ISc7oWRS1NQDRj4BKFUGRAjIJfK6WxqB2xarEYSLUEMmws5U3oOaB
	 SkZ+jVcv7+JLrVxYWxD613ZxFKp3rlGLSUjvpZhRrZYuvcnp6o2YB6U/OCsW0WDrdPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=MNUUMdgf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B9D606A325
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 16:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B9D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=MNUUMdgf
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4ada9579947so6546067fac.1
        for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 08:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796056722; cv=none;
        d=google.com; s=arc-20260327;
        b=I2O3SXdA0ld7ybJvoLTDEp7YmcDhHNoJlrI91xzNIt7QOriiaa6C4fErUfJy8+LbSs
         KgjDhsGO7bXFfZo18Bpgl8ht0Z7s4AMOpgTW4Ugq2HP3fFx+neO5aK+pNKQJds8yayL5
         ITwY/h4OBK+70WCMz1FyEvHVd70lD5S13O6My/SEBsVlqvcoDSQmH0hJkiqfkRbqqYas
         8J11eqWcaDQRUiPnOuSE2sXwLh9smIK2xmbKTMkvvB91+SXiTJdr8HPZUwwFviSBtH4t
         bxlVRmclBwV0YdXXtiJVGVFbK2F4uqy7omEvhSC4UlMSaxxVXYJfBtzGRD8ycxMAeZcG
         RtDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
        fh=8xHKQSB2PVQMes720rUAg6x/qXBdvRExH4Hbg6Rl5Eg=;
        b=WUynfrDQbV6s3/BibFeIc5UU8sHKVh9x8Ij5H6IksbI8z+op1KBeUpEdeIfjrhotAU
         HW8IhZd5yS/3aUelYBCxWkSvfL627HLMF4kgnt2cvSTLJJVwMGc2XK4MAu04RyboV20m
         63m0TSe/DTnJYgBSKcGyF85L8tCI+Q5M0JdfGUKIjSGvs9FYG+VpaXJa2jaE3NvJB+PQ
         glSNCYaXYGFjTdl5IhmkwLU3yDAM1tjxemeTJFvIwsSNFzPgXK9uaRT3HqcnvfDkDc0b
         zKJn71T2JdSZlCTQoGojo6kTDHInBgpfID7RuL8GJt0jfoLppEYg9aun9tM/cqeh1wMg
         FYnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796056722; x=1796661522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
        b=MNUUMdgfpdbOccUowi+g6SdliMEQHiaye4Kmo6rcmdXanrbZ8+vQuXyU8zYI3/gdIo
         8E1SVh/lpujODovRHTlQ8SNE7JAhYAh9ixf8GTj4mDkYCup+FBGxM+0go/lKONechG9j
         IWu5exhUoAJ2yF6v5OaJ+j9m6pdwyRPDjm6fx0HiMter+KNqG4WEyBMRJH6bYgk7VDqF
         7+X8/HM2KW/YKx7vziwibN2YQBxDm9SHooFzB5XD3qAO1Axe9rfLQSZ7g2OY3wlQ6xuL
         +n1/9IP/EI2oNHOE5tDI5RwGdaOnq/bwXDIghd+xdaZKfFxurMKgZqoc4QuBylmYepQv
         DUxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056722; x=1796661522;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
        b=WaefCppxSra83FN3Zn9KvWEvvJyaMeRK98F8Um+Qtlf3pUYxpThdgu5VdmKVw1g/5c
         5YroZLqzXqu/CekOtfKpsCN9JrJozYrScVffWnJFWRUW3X5Qc3tOds4gZw13k2Tf+h2L
         nd+4ihb/ycerQv08nrME3ayK16RyGNxCUIllwOrYO+UScTodzXufcKqOuTWkbMVpGTvR
         jnmp1UW3F7FQrOIRGBC31xrEANre7QDB51A7g/I0+20OmbyVlVVJC5W87jP+4kPo8cCN
         iC5yivNFYKm/zNdyS2lsIJMTBfbJqYjhn9se0Yy4s6q8QLmT7ogUxC3hluUHtornsQE6
         iP1w==
X-Forwarded-Encrypted: i=1; AL+hErFot9oKRVw4L79yHA2HjJw18F8pc4EaUPyk3W6OvfqW3Zx1y9cVvojIdj65rqCVEeQ2UkXuv7QS9EXfgQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8sv4FhfFhHdl3WDNHWPnmM+bxKkPzDW/hU27Sw47bb66iD9w5g
	QRb6W4dOuxy4oZ1KesUWqW3jucDA12Wn/U7/GloQECZ5jf0YIAot4bWU3rdKc5CxQwdnF1yvJMU
	hMkUnqsvJCnZ7HePG37jwnH4nM8LqCQuTefX9Iy2dGg==
X-Gm-Gg: AZFdTZeVdswpOWrK6ie5tvx0RvWRuINFx8hELiPxmabszoJY8qCmI2btGq31otaYDlS
	8FC/pT4A//Oau6fwR91ail2tf6iL8k9zgODzsZKCs76DY7QgpE/zv3OsoGc5DQrvQ2k8bybeHTB
	XUzN0mDwc51Toh2gkkPFjM3r8tBARyKeIaNKmQ/kA2gcYyodj3uunD0vOMPoFdl7bp3r75BqRZu
	DMTlqG9s8+wKMPQkDh6DPOs2wX3TvbE0IrXbIUmXhr3nJHmnHVk5w0PG3A3Hvhr+g4ItwSr3Z6L
	BAHSyH/8o3kN1HB/TAXyNqMXFsZO1IZwsAdwpNlpJJ9ay96SkqNwISsUzaKbrP6tddC4oKQoeuu
	31Llc/Y6WGe017WPmP8D5/FrReYOGDSJh7MygNhoJml6q8H7oAZg73Pobtg2G9SQmvEHbqZI8Qx
	IoD7EDwacf63NO7x0xw+35ugaHWPg7u6qDVxqIoHqNTWPutjK83jzNBA==
X-Received: by 2002:a05:6870:961e:b0:4a7:c737:5a13 with SMTP id
 586e51a60fabf-4bc7bea3541mr32153226fac.4.1796056722618; Mon, 30 Nov 2026
 08:38:42 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260922-sensors_pm-v1-1-05adf2098b5e@adishatz.org>
 <arNzDkG8JmIWedwF@kekkonen.localdomain> <179014670130.2497080.16248724869350735374@ping.linuxembedded.co.uk>
 <arZX1fhR_hvg0nfM@kekkonen.localdomain> <7e748fc5-43d1-4200-9ad4-45d43d659e47@adishatz.org>
 <awm-4sz5H2NAcXsj@kekkonen.localdomain>
In-Reply-To: <awm-4sz5H2NAcXsj@kekkonen.localdomain>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 16:38:26 +0000
X-Gm-Features: Aa3M54ptvJbT8ISvbQRX5YeQ9QSqBlgV4DCIrTPfhsE2qdh34laVxS-goJ8eBOQ
Message-ID: <CAPY8ntCb21q85iGgjemUJnHbKkjWvhMraweaUHiKzEWoxW+kAg@mail.gmail.com>
Subject: Re: [PATCH] media: v4l2-async: link ancillary device runtime PM to
 the sensor's
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: =?UTF-8?Q?C=C3=A9dric_Bellegarde?= <cedric.bellegarde@adishatz.org>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Hans Verkuil <hans@jjverkuil.nl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sakari and others.

On Fri, 27 Nov 2026 at 17:33, Sakari Ailus <sakari.ailus@linux.intel.com> w=
rote:
>
> Hi C=C3=A9dric,
>
> On Thu, Nov 26, 2026 at 07:23:32AM +0100, C=C3=A9dric Bellegarde wrote:
> > Hello,
> >
> > Le 25/09/2026 =C3=A0 13:15, Sakari Ailus a =C3=A9crit :
> > > Hi Kieran,
> > >
> > > On Wed, Sep 23, 2026 at 07:58:21AM +0100, Kieran Bingham wrote:
> > > > Quoting Sakari Ailus (2026-09-23 07:34:54)
> > > > > Hi C=EF=BF=BDdric,
> > > > >
> > > > > On Tue, Sep 22, 2026 at 09:39:12PM +0200, C=EF=BF=BDdric Bellegar=
de wrote:
> > > > > > When a sensor's fwnode references an ancillary lens or flash de=
vice
> > > > > > (e.g. via the "lens-focus" or "flash-leds" properties),
> > > > > > v4l2_async_create_ancillary_links() already creates a media con=
troller
> > > > > > link between the two entities, but their runtime PM states rema=
in
> > > > > > independent.
> > > > > >
> > > > > > This is a problem for devices such as VCM lens actuators, which=
 are
> > > > > > typically spring-loaded: holding a position away from the sprin=
g's
> > > > > > rest point requires continuous power, and the position is not r=
etained
> > > > > > once power is cut. If such an actuator is allowed to runtime-su=
spend
> > > > > > independently of the sensor, the lens can drift back to its res=
t
> > > > > > position during an otherwise active capture session.
> > > > > >
> > > > > > Add V4L2_SUBDEV_FL_PM_LINK to allow an ancillary subdevice to r=
equest
> > > > > > that its runtime PM state be linked to the associated sensor.
> > > > >
> > > > > Interesting idea.
> > > > >
> > > > > The IPU bridge has created such a device link between the VCM and=
 the
> > > > > sensor as on some ACPI systems the VCM is in fact relying on the =
power
> > > > > resources of the sensor. But to do this everywhere?
> > > >
> > > > Same on any Raspberry Pi camera module. The VCM is powered by the s=
ame
> > > > enable lines as the Sensor there I think which has made things
> > > > interesting in handling VCMs for those devices.
> > >
> > > Yes, this has been an issue in DT for a long time. :-( I'm not sure i=
f this
> > > approach could extend into a solution for that though.

It was a related issue that I've cheated on downstream. I added a
regulator notifier hook so that if the shared regulator is powered up
then the lens position is restored to the programmed position, so you
can capture in-focus images without worrying about the lens driver
subdev.
If only the lens driver subdev is opened then that will power up the
sensor as well, but normally it'll sit in standby mode until told to
do otherwise over I2C.

I know it's not acceptable to mainline as I'm relying on there being a
common regulator, but it was a pragmatic solution for those not using
libcamera on the Pi.

I'd not noticed that libcamera keeps the lens node open, so I guess we
will still get hit by that issue and it'll keep the regulators powered
up but the sensor in standby.

> > > >
> > > >
> > > > > VCMs traditionally have been powered through opening their sub-de=
vice node
> > > > > and that hasn't been exactly neat API-wise. It has been practical=
 still,
> > > > > AFAIK, as in order to control the VCM, you have to have a sub-dev=
ice node
> > > > > open.
> > > >
> > > > This is an issue though, as libcamera opens the device nodes and ho=
lds
> > > > the file descriptor when it has a camera. This means that even if t=
he
> > > > camera isn't streaming, the VCM is powered on and causes power
> > > > consumption on mobile devices which people then attribute to pipewi=
re.
> > >
> > > A practical fix for that could be to set the current to 0 when stream=
ing is
> > > off.
> >
> > For the zero-current route: lens subdevs have no s_stream, so how would=
 the
> > VCM driver learn that streaming stopped? The device link gets this from
>
> libcamera would have to do that. I don't see why it couldn't.

I'm going to play devil's advocate here. This is still "Video 4 Linux
2", not "Video for Libcamera 2" (I'm waiting for the proposal of a
name change).
Mandating that the use of a VCM requires using libcamera would be quite a s=
tep.
Then again it's libcamera that is keeping the lens driver open and
causing problems in the first place, so fixing it there is likely
valid.

It's worth noting that devices like DW9817 are bidirectional driver
ICs for +/-100mA drive. So the zero current V4L2_CID_FOCUS_ABSOLUTE
value would be 512 (of 0-1023) and not 0.
Is it better to add a new control to the VCM subdev that gives
userspace a device agnostic zero current power down? The driver can
then take whatever steps to adopt a minimal current state is
appropriate for the particular driver IC (probably with ramping to
avoid "ticks" as lenses hit endstops).

  Dave

> --
> Regards,
>
> Sakari Ailus

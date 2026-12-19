Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642993;
	b=uqvzhbvnyNR3LvVDWP4akGWUlmG6eifKX/+D1J/qgDuRgLEFWSJnd91QpAg/NuoAfLdD
	 SRMIX0zI9soifw6sSlJadNcabZfKDLbXxBVc/m1p0jt+yI0YAsZfVw0NaxnfNlRUPMOsN
	 LfoleIfbfAAWdhtELCjEq8t/IC5iHzpTtt4MHct0aMqo/x/Dxs3CcTRhvmBnIbcEc4ygh
	 gD2mYAD8nhM4MuCoNJZStky7ihHjN4suRS72h8tgtwuKbkx2TUxp3fVGHYi1rPb412IVJ
	 tlZB5fyeAIDmZQ+OskOIf2LKqJ6x5XkTcvPZ6H9B+QcW4kClBBbBX76iw1nIwiYpcxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
	b=5eRX9c4v+aFrvJTh61/OUphuq83kV+mHA+Z31xZiOo4dMDNbzKGthlG11vm3Rxz22bsJ
	 tResbZPLIUPR5UNqHoYEYBYLKsblqjsP9XIHGsh5XTbrajul2aqWjGoQlocYoKSzJ1NZu
	 BRDJodWh4iJzndeBJuPOq6RCk01P8EikxH8wp3Fz48U0sRLTDMere9EO6G8ZH91QEC0AF
	 r+uXBXTEbwvMKU5TMEtzYnhotAsrTZxDv1C2ztmS7KxRSKsZ9Q9HdpgPctZYL1Dl3oHCo
	 xXFlusrVenaUVKvLqC8sNP/tJSDl5C/niOuazlecAm3t2o0C/hYTM6XlcTro/Pl8u/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1Iw0Zoo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748B6606A32F
	for <phone-devel@vger.kernel.org>; Sat, 19 Dec 2026 01:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1Iw0Zoo
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-6806c12999fso2388705d50.1
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642992; cv=none;
        d=google.com; s=arc-20260327;
        b=UaGJc8YpXETvYn9EAfde+bKvY9QI4w7f3Zc81G4W8rO1IsVhmekbwTXd//P5ocLFVG
         mgk7tubTZ3y6oOhPfbMbuU1YarlDHSdP8Qq2xu6EoZO0mSPbB2tpeyobkgkoTIWqkp9M
         JmCZG4U0Ito5KX6NBv1x0a6YWWaBrP6QOSLEGopgMiImlUTB7c7wHfpMHtpbty809oyN
         /KEDBVIOGDgkl94lbcIrmxmwyct0O0Vu39jhbj9HnwcOuZvEN+32bxDEQj+I4QFrs869
         INtq2TLyuuOCH2HbPO8b0fzRvK0y/SV0YNrkIO8nf3gYuFgsTrBmtdwfOb0U/JQWi5W4
         J4Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        fh=Y5fFf28Hex9X7KzGl6yP1SsN8sOBj+L7pxuS4fwHSjg=;
        b=qGgjI7Dq/eXrKdrfDdXZXFwSygLeijG0tm/uJMIfy7W1ORhfiEKrGXVTIUDEPPjGD4
         hjzPCic+RgPh3wy/FOUIB6rj+wYX63e2a6rLyOFW2Z6GYfbwYb6wNTe/rsW0w49nn0og
         qn3EiBWbr5t/6BYsnQ96YWmgrpHcTj8lG1GzkfnQnkijDJ5diUkRi377+Ki1VNZQ7XKL
         2FnlDKFzwV59PzOO/7OokvC83aN+oRmD0U73ha1xJjJqoVlesZc/7Y7axu8GWksHOKFQ
         7p5Llsm9m6RYx9C4PiYR5ieUoEh1tCz6CVeMQKh1qRcToFYCq1lPsGooftzWjmrD+Ls8
         RWFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642992; x=1798247792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        b=h1Iw0ZooHLstx4OcXYdR7dgcTPCHtONYtSCjTAPa4YjYBL+7qEIHvdaXaeYu2Zh2r8
         kgx321f4hTZ3VHQJmx+CWOnhwXkHRQxhhtXeJMkJQXVDCbY01/YLnC51SaCa9R8Co3wp
         roy1M0iNSBpKkxY3T6WqHwzpo2i7fK5g8FcaYyRqZLSo1abdwpXTZ9YYG98RtSmdSesE
         Km4mONmewcT6xvIuI6nuSTeejJn1JoANh7rEx82cPkE3nhhhz4IzBPW/15qiB1DMqXPz
         PUKSbZgq2RFA5AsGKZQfwzpIMiW3f1uM0uV170UpUlaQkgTt9mXZ3O4KCkBMocGrLIyU
         8Mdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642992; x=1798247792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        b=dYMxw/cWt7KYBlOLpPN1ULTTDUH6ZGYcFqGHxPtMYppdLlUqEVBIFE3L6tluaptm/q
         qqIQAbupD05dgJIW+I6v2C+Xyoho7peOI/25ugMDTiAncOL73JpRcVy0Tru8t/6qqbu6
         l4lXd2Eo72KoebQOmUQAVKXUIxkPkuuZ5mIsyqgldTbVy/5pdde34CL9rS39K/EgzG7T
         Hw6n+AdGB2n8QpSAwMLnROox98i9w4tLCqBuieTeaOM8a+V9FKZQlliIJi5kpkYQ1I4X
         He6ZqP/5tjmMaYbXpEYmHGPmKlLbbDhYjo6qO0dAVG4Y7nT+WwOe9AdlLkVS/IXrcMPC
         bFrw==
X-Forwarded-Encrypted: i=1; AL+hErGih4rZnYVqZ1xI/o9BwY+D0JSa836gDFzvc+YydFtlQvLtKirURsAU9K8G4pR6DEITwA3RN5mgx0lE7A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVyHp+ABBBFcoGrXRsWDyilrSM0oEnLeAenP++qtHKXfJiRBS4
	giVeLLhxkooApoPN0tSkGdKIdtcInDepOi/lVfNGH4CCSag4trrB8W8HySnFVs4vQKhB2y/MgUp
	78riohoNunk3q3Ne3K3kHNS0ZKKe1zlo=
X-Gm-Gg: AZFdTZdqq6waKzQ2PRnlxttNhy9L2vw937W97Feci0/xGaKoxzsNvYsPbNf0nzMb2jY
	UymhLgwl/3llB45Wde5RqRoyuobAieWYnusE4ndl9NW+aQZB7AdDQAADLaVsd83ZRDQzSSQCDt3
	vPh2wBgP5QbrxG18MsGGdczk4LBvS2g9hen71JSCx3V35b6w58ARL6s4e+Sp533ZI5lQzvLEBNH
	YOdRazYYtDmOahm1hw9h7zWRwyTmEM9F75QHCOL4zkXHxyYfZqBRjg4/evvQGQn0Wx+gAMVvxvt
	laqDJGibujUlrQQZFbSWVOr7rbJ+kNOt8DjluTmA6hehyNWnJ+ZEuulfJaydKWCwHvy0wCorlXy
	YuEyHWPpesHUuMOjAj58a/NpHs5TQ3rDEF/JrfpxczcH+tiU9BOnwh+sFJEz2tqO8NwM6kAMj0a
	Id1RGqIuhGPlbAWZAgXbUfpYEJ0WIoFd7NNBgmPNWnnv20taA=
X-Received: by 2002:a53:be50:0:b0:67c:1557:7b48 with SMTP id
 956f58d0204a3-681d9e38b40mr31648d50.64.1797642992345; Fri, 18 Dec 2026
 17:16:32 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com> <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
In-Reply-To: <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Fri, 18 Dec 2026 17:16:20 -0800
X-Gm-Features: Aa3M54puTUK06JHQYZI8A2O1sXpWeXVClxGwZUn8BsV45XuCL5439iwSTuXzrts
Message-ID: <CAPaKu7T_s_pwgkMfbcs-r7xM4BEmR2MPqC+iZD40nwywX=QXuA@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem device
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, venkat.yadlapati@yahoo.com, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:31=E2=80=AFAM Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Sunday, 13 December 2026 09:32:48 Central European Standard Time Venka=
t Yadlapati via B4 Relay wrote:
> > From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> >
> > The nvmem device is registered with a size of 4 bytes, but its only cel=
l,
> > the shader present mask, is at offset 0xd8 of the shared memory. The
> > nvmem core then refuses to read the cell with -ERANGE.
>
> I don't see how this worked for me but wouldn't work for you, so
> I'm pretty sure the difference here is that your DT is doing
> something differently.
>
> Plus, I don't see how you can get -ERANGE from a read from the
> nvmem cell. nvmem_reg_read and its children don't have it,
> and I don't see it in its parents either, e.g. nvmem_device_read.
>
> So please elaborate what's going on here, because currently this
> looks like a sensible-sounding but incorrect change.
I am seeing the same issue on v7.4-rc7. I think this is caused by

commit ae35ac13e1a527e9daae791598cbb1c11e0026f9
Author: Sanman Pradhan <psanman@juniper.net>
Date:   Tue Dec 1 23:26:56 2026 +0000

    nvmem: core: reject reads and writes beyond the device size


>
> >
> > Make the nvmem device cover the shared memory, as its read callback
> > already expects.
> >
> > Fixes: aeb6d7c676f9 ("pmdomain: mediatek: mtk-mfg: Expose shader_presen=
t as nvmem cell")
> > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > ---
> > The shader-present nvmem cell is at offset 0xd8 of a 4 byte nvmem devic=
e,
> > so panthor's read of it fails with -ERANGE.
> >
> > Found while adding the MT6983 (Dimensity 9000) GPU of the OnePlus Pad.
> >
> > I used an LLM-based coding assistant to help write and split this patch=
.
> > I reviewed every change and tested it on the OnePlus Pad.
> > ---
> >  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmd=
omain/mediatek/mtk-mfg-pmdomain.c
> > index a52e71b3912a..e6e4be81016c 100644
> > --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > @@ -888,7 +888,7 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_m=
fg *mfg)
> >       config.dev =3D dev;
> >       config.read_only =3D true;
> >       config.priv =3D mfg;
> > -     config.size =3D 4;
> > +     config.size =3D mfg->shared_mem_size;
> >       config.word_size =3D 4;
> >
> >       nvdev =3D devm_nvmem_register(dev, &config);
> >
> > ---
> > base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> > change-id: 20261213-aries-mfg-nvmem-b155050b80d4
> >
> > Best regards,
> > --
> > Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> >
> >
> >
>
>
>
>
>

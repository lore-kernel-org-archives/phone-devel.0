Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155202;
	b=BPuIVKzfMlIlEHmRD+PVuFldb0DD/KPk4rJ89xNrYuBppYVbxrxguKIGTdKG8u8X0woO
	 3zWnNolbc0foMCGrI86xtrOVh0I8wbmJQECHYqZIe/n6akLsDQGi6NuFpB1HyDI5j8g6s
	 XZY2KUjtuaEjgVpq71DvwgH9CjJOFTbBfCxuJhVZoDJcIS7lH1xR0qQTq/l2u93j4inYJ
	 BtpZ4XHTB3hnvGiyG83XYoueNmNDcK26LGI8PyzA/ebEGDue3jgkPBLqPqGe/ozuicaOL
	 98ZQXBprf042mpCSHpVZy0Z9u9wSpDh9zWi26awFwD/WmZ5oLDA8NG6eSFM6BtjHv4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155202;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=tm9sfNNpu0xEKPanyatIp5YHzUBzwxpL3y7NWUJz7m4=;
	b=tE9wtwQpYHMHva1dYEY2mUgEZdXAgj/Ha6m2cMteUtxJqCuaoFIcGN1E7YJ72xHNSCnU
	 DnY4wMWSjFksaN0yxGXg3w6TlKlM0b38JaoTc53mz4d+i3Kz5hZRCSgL6sGwyJ2L1051c
	 nGqzb0DRkQPEiKjrCtwWo0VMGPftYVULDrL+8pHgWVfkJ+0bvRTwBXKcM8lHvRN0X25Rr
	 o/ClfnH6V1gY4dkpecCeAWl8IL7tJi0MNaCKF9lQ77N5HKwB7fMdSDxO5iwFL1l/0gwSb
	 jdkswGYXmporvR0/JbcqUzCiIpGbk9VL6yQUzOHAVkgd3J7+8CW+XjxEOqJ8KGFWXJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=vroDD5Dk;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25216606A32C
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 09:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25216606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=vroDD5Dk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797155199; x=1797414399;
	bh=tm9sfNNpu0xEKPanyatIp5YHzUBzwxpL3y7NWUJz7m4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=vroDD5DkTOqa9x7wj60mW99BmfjEKDHXfRVb+Px/EMxHfj/R1Kpu7ts2KX6tjgKfW
	 HoGy4sS+lSZ7AnQeFW815k7+FCJU5qJDrXFAOgB4tiKOde03Hfxcqu0nhz0VMUjrLF
	 0NaxVU02ja43Mfcjf2elLqEzxXA1DKvWqKeIhT9AuLdhazTaqwJ3f4lyPQj+jMvNhp
	 fUb94sET3yJxh+Cmbv78iNgG4rOtNKfTijn4E6ho3Q/1IzU35+925+cXrF1XrpW/MJ
	 gADnBfvInL8uuIAm+lNZvBRpCMUIuRF0Uh1kc2fZCedMPJMg3jfRGcwwCXZUo1ZcMt
	 r5Hcp4BuDCmpg==
Date: Sun, 13 Dec 2026 09:46:37 +0000
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the controller
Message-ID: <RDnDzSZWplWoK-RyYBxJEM9XYj-i3yAu0ZioNHkhs9HLIjRsM7hKfwvSdxr_NkfTWh_1LsREY2VwbUcNbbDSYZNpKWZ4wyFkd-cxgdnOCj0=@protonmail.com>
In-Reply-To: <20261213093327.1123580-1-venkat.yadlapati@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com> <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com> <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com> <20261213093327.1123580-1-venkat.yadlapati@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: ab4122db166aa537fd51aa4025d5cdce43484faf
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sunday, December 13th, 2026 at 11:33 AM, Venkat Yadlapati <venkat.yadlap=
ati@yahoo.com> wrote:

> Hi Roman,
>=20
> On Sun, Dec 13, 2026 at 09:17 UTC, Roman Vivchar wrote:
> > This is the wrong layer to handle this. Nearly every mediatek mobile So=
C
> > since early mt67xx (and even some mt65xx!) has this exact issue, includ=
ing
> > many MUSB-based SoCs. Adding workaround in MTU3 doesn't fix the problem
> > properly.
> >
> > This should be handled at the PHY level instead. Take a look at the T-P=
HY
> > draft [1] and check if XSPHY has similar way to force role.
>=20
> Thanks, that makes sense. I followed the MediaTek downstream driver,
> which forces VBUS in the MTU3 device MAC (U3D_MISC_CTRL) for this, but
> I agree a fix in the PHY would cover the MUSB SoCs as well.
>=20
> The XS-PHY has the same U2PHYDTM1 register as the T-PHY (the driver
> already uses its FORCE_IDDIG and RG_VBUSVALID/AVALID bits), so I'll try
> your approach there: force VBUSVALID/AVALID/BVALID and clear SESSEND
> when the role switch sets the PHY to device or host mode, and let the
> OTG mode drop the forced values when the Type-C controller reports no
> attachment. If the device MAC then sees the session end by itself, most
> of the MTU3 changes in this patch should go away.
>=20
> Is your T-PHY patch going to be posted soon?

We're mostly busy with mt6797 right now, where I can't test role
switching due to lack of an OTG cable. I'd rather not send more
mt6768 changes until at least initial DT support is merged.

> I'd like the XS-PHY change
> to follow the same scheme (a per-SoC flag in the platform data rather
> than a DT property), and to point at it in v2.

I'm still not sure if it should be per-SoC or DT properly. On mt6595
VBUS/ID pins are physically present, but as far as I remember, from
mt67xx onwards they were completely removed. Your pinctrl driver
should tell if you have physical pins.

Best regards,
Roman

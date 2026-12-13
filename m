Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153473;
	b=We/wpq4qaRT0c724mDgKTMZfOPbaqrS4BAEIUoeOrkXp5lV9qWw70x5J26xx0J2UeD5t
	 DliggWIwM3yIY2B4bpEla5BErwOy2vqB2q/Y7e0F4r4hREjBE3H77VK8K3gFRsHCtwSHj
	 M3e0A5g0E5YZa/h+nOKokEyGiGeOf1a6izgWBpyHJBOHUkDi4PXKaDAU4DxB1uuLRHzPw
	 aF5JkyAbjtxVmhOAOHtEP2TOVmtCKLlVIR68X7gV3SEIWJS2FMF7UnLnEP602hKRQnpf/
	 QJb7h3vq98tyRiynSlOPpe6gUFuoUVb+jbbyb4/XoE4J8LmMgabJZT3mf7l2R4eoT9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153473;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=tCHRVmQOAJaXVP3PFbGNNIIuOTrmnnSYykHU9h12tj8=;
	b=wA5z6hNitlxRAYd0Fw5PCejs7ZddmzQltgMG75fSdp8yDmpxooupmD8u0W3uxbwKFrN5
	 Og8qjkOSyg71z3Psbzpcg+ETALN5sp0D1XSxIc818VgzkLWnJ+e3w/9KEWqZNqw0HlWL6
	 GX2BaGwy6wanUPCgMnqVaBg65EXWq26TqntvhM0vQh6qPiv0X5oBOO8NJZNsT9uHptAJh
	 F/lxbilef6rHkR8JZQ9OYOOR5V+df1rgc0ObJADPEhDSTti2pyxDzSG8HTbDZSpU5T/1T
	 3HIigVmszVh5r4z+SZEZlLYk8egN5vVeXq56ia2jFBf7/F4wEvJzXd1nxsU1J4LowOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Z4SQkl0e;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5457606A327
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 09:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5457606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Z4SQkl0e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797153467; x=1797412667;
	bh=tCHRVmQOAJaXVP3PFbGNNIIuOTrmnnSYykHU9h12tj8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Z4SQkl0eFUJZN9o4i1s8rnsqUewrFXuDlGO0ANeE/KOa5L6Q6KnZ/Xwwset7FBiy2
	 v142q8rIA+9YDFcJ0QVeJS0uEOmqtIpFCUh7+gnHK3bKySNv9Ca44O/hgGzJC2C3MG
	 q+10vdMecQmgNKSneBRh1zwnFjSKLKPqp8xuCwpRQRTyrT0RtNbiLicJcne9uOvJoQ
	 LOthUuf5KZQ2PLJxYD0PZpUQj1UTvpYq/AuJcYeR7sVs1h4ts8MaNOIL8MC2/fIFDf
	 8A2oa3xVOvzN9QsgmdmUxjjK5KKa7NilhKHmJwBKkDwY2Mwrk+XJ9DtExvxvGkKpC/
	 tMxs+xk1oqkFg==
Date: Sun, 13 Dec 2026 09:17:45 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the controller
Message-ID: <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com>
In-Reply-To: <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com> <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 99639dd7a0d1507a5d893ab4262774c1bc37a41a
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

On Sunday, December 13th, 2026 at 10:36 AM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> On the OnePlus Pad (MT6983), VBUS isn't wired to the controller: the
> MT6375 PMIC senses it, and its Type-C port controller reports the
> attachment through the USB role switch. Without VBUS, the device MAC
> never sees a session, and leaving it in device mode while nothing is
> attached keeps the controller and its PHY powered.
>=20
> With mediatek,force-vbus, force VBUS valid in the device MAC while it
> works as a device, and start or stop the gadget session on the role
> switch requests instead: USB_ROLE_NONE now really stops the device
> controller, after the gadget driver has finished its disconnect, which
> it may need the controller for. The role switch callback does this
> synchronously, so TCPM can't use the connector again before the gadget
> is detached, and the role starts as NONE until TCPM reports an
> attachment.

This is the wrong layer to handle this. Nearly every mediatek mobile SoC
since early mt67xx (and even some mt65xx!) has this exact issue, including
many MUSB-based SoCs. Adding workaround in MTU3 doesn't fix the problem
properly.

This should be handled at the PHY level instead. Take a look at the T-PHY
draft [1] and check if XSPHY has similar way to force role.

[1] https://github.com/mt6768-mainline/linux/commit/3ebfa3c6feb97a45716a095=
a80b69191f8c9f55c

Best regards,
Roman

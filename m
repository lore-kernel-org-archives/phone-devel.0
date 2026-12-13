Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.251.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154104;
	b=KaHKiKtX/ceNo9DS4O7ZWEAQY8244UdK9pcrIz//mUs5iE2v0OASBFtD84MgyrEk08iU
	 4IC7MMvVIOkitM0MpsLFakz4oStzLLUDmVygGfIgU+bE0V90Cl8Dojlpd0+T2rLdDyXWr
	 HhPP5d1nV+6fiJ7L4Fb69vKz2FpYFba2yuEOkpRElPNKt8CWsuMl+tf2Hr60g8YrQz9q+
	 PuPbDTOiMkFIXk0gwT3MRNlHVQKh9z22GboZxZPte140GOMWGeHs+5kBmy/1YewQkbpX9
	 UPWhCBvjueXfox898uNWh4hcYVluz7xHHq408Bisg92SQu/fSGHNKHbZIEbMbc5x8LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154104;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Date:MIME-Version:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=X0aRKjjfqgYIIXwprl2WzIXMPc5hCL0min2eJf6uGkk=;
	b=c3pzutAZduJBRlj2qyXi+Cxb8ih51Jdv95o4cZ87atKhm4+7NQOv4BFhAwJMjjTg/77Y
	 yixz4z1Sm4iMlHhg8Hysdh8+nIPJFMtzjQXNsMg1Z7NbYJE88u2ggYT+U67q97PRfZjDn
	 CQm98SsYxh6APqwPuoRVD15WhfJvatjD2tR6+4J/co4iHraVklE5j0pN/Kn683U0xO5LU
	 U1Yj/mdTxjjs0S5MkO9i/+zWQYQplHDdOQ0IrMVI9OkzR3LhViUK4VcldgzjEvQbkxcE1
	 fxpw2n7spdWPUrY6vcUyYIdyDPPuyAeGwxcExwZ64yRDON4hWPBoWPILaPOXIbwkq+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fhannenheim.net;
	spf=pass smtp.mailfrom=fhannenheim.net;
	dkim=pass header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=h5pVccmY;
	arc=none smtp.remote-ip=188.245.251.181
Received: from mail.fhannenheim.net (mail.fhannenheim.net [188.245.251.181])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE9B606A31D;
	Sun, 13 Dec 2026 09:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=h5pVccmY
Message-ID: <36b643fc-a829-4c2a-a28d-335727d49e0a@fhannenheim.net>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fhannenheim.net;
	s=mail; t=1797154094;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=X0aRKjjfqgYIIXwprl2WzIXMPc5hCL0min2eJf6uGkk=;
	b=h5pVccmYYJFbwOhFd85Uc9eOK36JPpUszI+FJu/pqg9JLs8N4lwKTdblTMiucAyUp4qGDs
	9zMz1fO9LZvhxgePjJ5rVwvxLz/o+tvk4gysB3ldzBCbh32AEbBcGN3Q8V+O58AZXsGK6d
	BHfyP4LDy3DUH+K1X8wxGpPpMJWqWIU=
Date: Sun, 13 Dec 2026 10:28:11 +0100
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Frieder Hannenheim <git@fhannenheim.net>
Subject: Re: [PATCH 0/7] usb: mtu3, phy: xsphy: Add MT6983
To: venkat.yadlapati@yahoo.com, Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 phone-devel@vger.kernel.org
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
Content-Language: de-DE
In-Reply-To: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13.12.26 09:34, Venkat Yadlapati via B4 Relay wrote:
> USB for the MediaTek MT6983 (Dimensity 9000) on the OnePlus Pad: xHCI
> and MTU3 controllers, and the XS-PHY with a BC1.2 detection submode.
> The VBUS is sensed by the MT6375 Type-C controller, not by the MTU3, so
> add a way to have the VBUS sensed outside the controller, and a
> synchronous variant of usb_udc_vbus_handler() for it.
> 
> The BC1.2 submode is also used by the MT6375 Type-C driver, sent at the
> same time.
> 
> Tested on the OnePlus Pad in gadget mode (USB networking).
> 
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> Venkat Yadlapati (7):
>        dt-bindings: usb: mediatek: Add MT6983 xHCI and MTU3
>        dt-bindings: usb: mediatek,mtu3: Add mediatek,force-vbus
>        dt-bindings: phy: mediatek,xsphy: Add MT6983
>        phy: mediatek: xsphy: Add a BC1.2 detection submode
>        usb: gadget: udc: Add usb_udc_vbus_handler_sync()
>        usb: mtu3: Support VBUS sensed outside the controller
>        usb: mtu3: Set the USB2 PHY mode on role switches on MT6983
> 
>   .../devicetree/bindings/phy/mediatek,xsphy.yaml    |   1 +
>   .../devicetree/bindings/usb/mediatek,mtk-xhci.yaml |   1 +
>   .../devicetree/bindings/usb/mediatek,mtu3.yaml     |   6 ++
>   drivers/phy/mediatek/phy-mtk-xsphy.c               |  10 ++
>   drivers/usb/gadget/udc/core.c                      |  22 +++++
>   drivers/usb/mtu3/mtu3.h                            |   9 ++
>   drivers/usb/mtu3/mtu3_core.c                       |  23 +++--
>   drivers/usb/mtu3/mtu3_dr.c                         | 101 +++++++++++++++++----
>   drivers/usb/mtu3/mtu3_gadget.c                     |  35 ++++++-
>   drivers/usb/mtu3/mtu3_plat.c                       |  12 +++
>   include/linux/phy/phy.h                            |   3 +
>   include/linux/usb/gadget.h                         |   1 +
>   12 files changed, 197 insertions(+), 27 deletions(-)
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261213-aries-usb-1306f9abcd4c
> 
> Best regards,
> --
> Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Please stop spamming the mailing list. You are sending too many patches 
to review them all. Pick one patchset and get that merged before the 
next one. You have sent 100+ patches at once. That is just way too much.

- Frieder

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180649;
	b=Q5WQpkKQJWW64j68oNhYGhK5vx3Nk8l6K1O7CtqniXAvkEje5ZQXFclQDqJSViQQEYMY
	 oIOW5iYNgiKZRXkQIglBPbqJzb8AKwPPeSqxbVPVh2Ka8gAl4bY284TuFDpOEfVzkp1IS
	 hOeVT/M52aczCeH9DenBy/5Vv7IYRzg3pE8Zlcjnd310QTD+0JrlnsAR5bLgNAEbuBVxu
	 b55uYWB32pFlHZr8DC1KLo71xQTb163TrWVCGJwlBqvGHeKjNhhv2Ywt7kVINFby/0pei
	 sYu4+BymUmvyBjNZV7VaslpHZcdSmjY/rpZvHAZHf8n6qoavlANvgsZxdoXq56ltF4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180649;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PcSD09R2h4pPTwiss1p+yW7HWQZwjUK2oq/VlKo7T28=;
	b=ly3PmwsUL0zrn/Q76poqt/NDsobelQNLp2MSX87ygDi6I5Ox2nB7EiykUx1HOROIOed2
	 r9Rpn//S1mFBmSRwnzqD87oBLeBEGGqp+fRMvInrRbTONNPfUH7bJMfkAJRP2VcT2JzN5
	 wvpkaMBM9Nm8iMSy5IbTLfpZ92sdSQWi5FDdEAdTA/jaVeuPvxOVZa1OLMIRIZ8/Qvp1w
	 KcLEzt7E/uR2aAci9NNR5BnIMIb45PW2+V+Ga0vclWF2/O0gaT1Po1jTGHhNURGf7UEN+
	 Mgt+T0Dv+XKTnIKKoXuSDxPXp2owWuafdnwsuDcvXzoldWbbRDOGMCsEd7PcJF/N+OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNb0AwrN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8867760A263B;
	Sun, 13 Dec 2026 16:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNb0AwrN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180649;
	b=1N5tZkkkHXqM1HJS4Az3V2ET3M5w/JV9ppgWY4U/8ZBeWMxc+i0iH+c+Zj8UJqda60Aw
	 LzPF4aShI07lkJy+GPycYrCFYfHJynLOcBQ9eiZ1mDnVs4fDid9vLa8U7w6nP2UgMpma/
	 JVfki+6bxdzHFhxrNk6U49Ip6BRe4H3WHPnGZj9GNFoYZbLOUQpsuP9o/TwBf8yppOuLG
	 ZONOpMcMH/6wEMj8IA+KxYAZ7SfBe5mUxMoDvJUQj70opGi6Urhwehu3g0rVQrSUXOnaS
	 WXUGlzBsra2fsp8Srs/nMaMvZAoI9rr9oJE7b7Hha7bVfr39k9u0h5BgvmVy8pl3Wsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180649;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PcSD09R2h4pPTwiss1p+yW7HWQZwjUK2oq/VlKo7T28=;
	b=xCV0dsiKv/e0rI//uYcN9lUCrvVED7r4N349jFI45cwyDA1wSWoDLqAEuYutPmfgKUIH
	 d0BILaaMdgoi0veP/Gbt3QSy1oZ7kcydE15dAHIbNfrXpj8E2/qvCWnGq0+okynnXdhOV
	 KtlcxfVI7rGIvvgwAHAICQ36inQunGLdH0ZbUU3ImKDxLnNNj7H+vBV0bEbOJa9oPOhSY
	 VJ776FFSk/Cpmp/X/t3FmTS1hRtb3ZzF7sOfOeJEi5ZqdZsynzerlxfY45rrJ7sHShV0T
	 aZ03yjIk4fS2eDc9OzsO4Bnmq2mOA16dQzrHOjGsnE9R33/UNg+ZOguoTjn0YOQZipQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B03931F01565;
	Sun, 13 Dec 2026 16:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180649;
	bh=PcSD09R2h4pPTwiss1p+yW7HWQZwjUK2oq/VlKo7T28=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CNb0AwrNiR8n40eKLf8ASytfbAZl/yCTpHS3Burvl25asG4b2L3VdwUxtcCP9MVlT
	 xoVMOO9uuoyGdN1EnK+niJJnbpR+URWjaD23tfhy3e7vXtXbUgPDqKI9+yERFj4Cl3
	 /rKScO+pd47jJzHLIuJzzVWvVpHNMcGX+a8YHNMJEVBuchH9sL80gnHUUVZb+7KGiv
	 3XH7Ct0BYDdhbIn6ddiixm9RpJIzv7dIiGCJzhkMLleYSI5mWKOA1GSZS4UXuejdzR
	 bIxg/n66v+thIcwzpmU/xcaCf3TpwSurKwaxTnF9knNDJN5GV6bw3vqTvN1ifSzINi
	 XytA4UeTz7FQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E47653596;
	Sun, 13 Dec 2026 16:50:48 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH v2 0/5] usb: mtu3, phy: xsphy: Add MT6983
Date: Sun, 13 Dec 2026 22:20:46 +0530
Message-Id: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NSwrCMBQAr1Le2idJKim68h6li3xebQQbSdpgK
 bm7Sd26HBhmdogUHEW4NTsESi46PxcQpwbMpOYHobOFQTAhueAtqqrjGjXylsnxqrSxFwPFfwc
 a3edo9cOP46qfZJYaqMbk4uLDdswSr96/buLIUHaSGVKdtprdNzV5fzb+BUPO+QtSrYyqtAAAA
 A==
X-Change-ID: 20261213-aries-usb-1306f9abcd4c
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180646; l=2897;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Rex2QYGvkD3/H/wsglFDm2KCm9Ihj8F3gouZbmnVxCI=;
 b=zfnVyl53/dM7c9+fZoXWCSH2n6PrIvjDvvMCZlUm+FrSv3oysXnzCkiPYDmm/VRN5/6NheNvL
 Sy+1XsuVDWrBHbngg88AxprddqzWuTHUSvvIEB7NvscEPpXDvFeaAI3
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

USB for the MediaTek MT6983 (Dimensity 9000) on the OnePlus Pad: xHCI
and MTU3 controllers, and the XS-PHY.

On the OnePlus Pad, VBUS is only sensed by the MT6375 Type-C port
controller and ID isn't wired, so the session signals of the USB2 port
have to come from the PHY. As Roman suggested for v1, the XS-PHY now
forces them from its mode on ports marked mediatek,force-vbus, and MTU3
sets the PHY mode with each role, OTG without a role, which the device
MAC sees as the end of the session.

Tested on the OnePlus Pad: gadget mode on a PC, unplug and replug, OTG
host with a USB stick, and a wall charger (no gadget session).

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Changes in v2:
- Rework after Roman's review: the session comes from the PHY instead
  of MTU3. Dropped "usb: gadget: udc: Add a synchronous VBUS handler"
  and "usb: mtu3: Support VBUS sensed outside the controller", and the
  mediatek,force-vbus property of mtu3.
- New: mediatek,force-vbus on the XS-PHY USB2 port (3/5), the XS-PHY
  forces the session signals from its mode (4/5), and MTU3 sets the PHY
  mode with each role on MT6983 (5/5).
- mediatek,force-vbus is a DT property of the port rather than a per-SoC
  flag (Roman): the MT6983 still has VBUSVALID (GPIO77, VBUSVALID_1P on
  GPIO76) and IDDIG (GPIO10, 20, 21, 79, 172, 187, 224) pin functions,
  but the OnePlus Pad muxes none of them, and only the MT6375 sees VBUS.
  So whether the port needs it depends on the board.
- Moved "phy: mediatek: xsphy: Add a BC1.2 detection submode" to the
  MT6375 series, whose Type-C driver uses it (Sashiko).
- Link to v1: https://patch.msgid.link/20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com

---
Venkat Yadlapati (5):
      dt-bindings: usb: mediatek: Add MT6983 xHCI and MTU3
      dt-bindings: phy: mediatek,xsphy: Add MT6983
      dt-bindings: phy: mediatek,xsphy: Add mediatek,force-vbus
      phy: mediatek: xsphy: Force the session on ports without VBUS and ID
      usb: mtu3: Set the USB2 PHY mode with the role on MT6983

 .../devicetree/bindings/phy/mediatek,xsphy.yaml    |   8 ++
 .../devicetree/bindings/usb/mediatek,mtk-xhci.yaml |   1 +
 .../devicetree/bindings/usb/mediatek,mtu3.yaml     |   1 +
 drivers/phy/mediatek/phy-mtk-xsphy.c               | 102 +++++++++++++++------
 drivers/usb/mtu3/mtu3.h                            |   5 +
 drivers/usb/mtu3/mtu3_dr.c                         |  19 +++-
 drivers/usb/mtu3/mtu3_plat.c                       |  25 +++++
 7 files changed, 129 insertions(+), 32 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-usb-1306f9abcd4c

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



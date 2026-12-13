Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150846;
	b=lfPpRLn7+hL1OVHqbXFJTi290/SfPhmVqqqRsxy5zl7ne1Gr6Pb+YRyepPwi+8tV7Jm6
	 UfGAsha1pxm9zvneEYputaO6/s/9Sb2xIejCnrXUHK25eLM8Cm96VNaAwLdp4OdTqb4f3
	 /ASRajit1oQ9UX8/R2RttTt4tv+I/RxMpb3ySHXVjBmNHkOYIRZHy3ZpemfkpbPc/s2yM
	 FjwJH7pTJGsUSfGtLSUU+TPWMPXBEOtM0u3Xhgj0n7XjZ8kfoCQOplJNtviois648aa0o
	 SZlVoDOdADuuESuijZt5wMO/uwEmas3qmMTMe9cyidrviXb0FP5fWY3r3L8XamoTgQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150846;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=b1jNX1mhTsNeT7kNsVFgjg2Vm9W8yVwKQmX090jaQAw=;
	b=oHqvCf4lEcDjgQiFwkUafLspt1eJZULSb3NoO5cYKTRFJ6esSLQ3+Www1kavC/uElKmB
	 6C/0ifrnhshg7wxzB72U6f3un+Xr7vemPKLiejhCphsGGJBcwt2+2fYYmy8J/uMaepNto
	 aZ0vvcjLJUV2aCdLDdrKqBodoj4GPk7IkFutNvOGtwF5W6iUzpTdByTMsBxkTfYwbbH2N
	 xKZsT5aCqPKrpHLMVvI+HNToeiYAHkoebu6LFkG7c+cxsn1QkehXbEckARLephK1hGOmp
	 BjUIAxo3s0owv8skPNEGU3B8P8cGzIyYICBC8jCDCRbI8wOT0YNQojxOWKX5tSXNQMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkFZJCdx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093AF60A6F61;
	Sun, 13 Dec 2026 08:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkFZJCdx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150845;
	b=tuYK7ExDRkR3yoec96R+XuFv1Mf5ektKVMvAMEK///2qp/JIcTw7bNJ5zxOTIC0o7s0P
	 YLvHXkRbbDg0XWaaPbxdkfrozkOFXDqstX4WGbZfT/bAdntoX8QCbTi3zFd59E/gy6OuA
	 dPdhOQjlVukoxkn2cfaTmbttEppZDUcsH3TQzPw3kYcT3Ct1GwP8gP1C0l9FC5u5hOJiU
	 OAHiY2VUAQ0PNzzggErDjHYM8AqJGQT8Hr1i0LXgW0vIYNxugm1wdfdLx5lCcyVLxzvGR
	 xJG4+iQEV7v8zCFODv16dhuuQ/ZJae6ZBGYMeuQAnK74Q4F9ZLrkYFtItZYK62OHxVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150845;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=b1jNX1mhTsNeT7kNsVFgjg2Vm9W8yVwKQmX090jaQAw=;
	b=AZlQsxjyJzhR/kgbGOpDpfrPYSjk+JlkDBWiKRSq+BQLNhmt4wIirb7dBJF9C4LBJ+Cj
	 Pfjh6O0EB+qlOjwRIAYR5B/gqfgCmivgFmK6ryniKhw1Kcog6DXFixlJaCna/wCasTeis
	 skoQZeYklHHHq79WxeAVc51L1c3SsFwD/dZCIXO7BkqmDeYxhhNVIMjFCdfRvCvcex06E
	 vWWEbIkh7/o4tyPtD16X2mVjSUgqdaVr415iGClkCxQ6NTizSh05DJr+uWzn9hU7xQusU
	 VLNXHUaJQ3exmvnA10vnGGxaJ8t9FnWkE7ZsSx95w19lpV40tYnsvlGSh1e1pa9haKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E27461F01809;
	Sun, 13 Dec 2026 08:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150845;
	bh=b1jNX1mhTsNeT7kNsVFgjg2Vm9W8yVwKQmX090jaQAw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hkFZJCdxFXAj/qPGPTbb/CvDpioh2PM+6Xn6m0vUoDND9usqgawxXBULRbky4xHLq
	 9Nv5MlpUaD21AfFMqajt1geihk9nJdTaPgPdIp87FoKxUHWdD9KDGVTZYKQ/sHqqgs
	 ib3COgCrJBgPfDD/rm7JTNzHV//Yl758vvs/3Q2SCvY8vKZPuF8vItjhp3+uRgyKXv
	 M5GWzgaTw3eWoJEqdOlPHN8l9NhsO3oG8XkeID+ZitbFNJ+pmMXMERx4S8kaM8xZ71
	 ByEjOr3tPxByBmVlIAhkuT+Yeh8oSfGEwbs9qrIen924hp0OK5ov8CQu4apV5UIVhw
	 09FuG2eehA+7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A2655330A;
	Sun, 13 Dec 2026 08:34:04 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/7] usb: mtu3, phy: xsphy: Add MT6983
Date: Sun, 13 Dec 2026 14:04:02 +0530
Message-Id: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBBA0avErBPSQqirRAu1saZFhZMRRHdPa
 /ng829gDIQMXXFDwJOYtjVBlgW42awTChqTQVVKSyVrYXIuIlsh60r71lg3Ng5Svwf0dH2vfvj
 N0S7ojjyA53kBCA0al20AAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150842; l=2137;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=va5uzFXa92cU00uBdc6c/v5VMCLsuDus1kBMXLfuCHg=;
 b=SsFoWwpL5FkT5gjfkOQJ45M224GY/x9V5H0A1toV/qncaFk2BgWCHG/Oq4wFFUqQnMrvB6D+5
 xo9/Df+pflVBb9gTad9OiIl7mmRWzkf9fTO854JPzS8gYnCGHENSsJE
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

USB for the MediaTek MT6983 (Dimensity 9000) on the OnePlus Pad: xHCI
and MTU3 controllers, and the XS-PHY with a BC1.2 detection submode.
The VBUS is sensed by the MT6375 Type-C controller, not by the MTU3, so
add a way to have the VBUS sensed outside the controller, and a
synchronous variant of usb_udc_vbus_handler() for it.

The BC1.2 submode is also used by the MT6375 Type-C driver, sent at the
same time.

Tested on the OnePlus Pad in gadget mode (USB networking).

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (7):
      dt-bindings: usb: mediatek: Add MT6983 xHCI and MTU3
      dt-bindings: usb: mediatek,mtu3: Add mediatek,force-vbus
      dt-bindings: phy: mediatek,xsphy: Add MT6983
      phy: mediatek: xsphy: Add a BC1.2 detection submode
      usb: gadget: udc: Add usb_udc_vbus_handler_sync()
      usb: mtu3: Support VBUS sensed outside the controller
      usb: mtu3: Set the USB2 PHY mode on role switches on MT6983

 .../devicetree/bindings/phy/mediatek,xsphy.yaml    |   1 +
 .../devicetree/bindings/usb/mediatek,mtk-xhci.yaml |   1 +
 .../devicetree/bindings/usb/mediatek,mtu3.yaml     |   6 ++
 drivers/phy/mediatek/phy-mtk-xsphy.c               |  10 ++
 drivers/usb/gadget/udc/core.c                      |  22 +++++
 drivers/usb/mtu3/mtu3.h                            |   9 ++
 drivers/usb/mtu3/mtu3_core.c                       |  23 +++--
 drivers/usb/mtu3/mtu3_dr.c                         | 101 +++++++++++++++++----
 drivers/usb/mtu3/mtu3_gadget.c                     |  35 ++++++-
 drivers/usb/mtu3/mtu3_plat.c                       |  12 +++
 include/linux/phy/phy.h                            |   3 +
 include/linux/usb/gadget.h                         |   1 +
 12 files changed, 197 insertions(+), 27 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-usb-1306f9abcd4c

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



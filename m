Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150847;
	b=kBqdltCBrQ2BQCSfm95a+ziSt6bm6qC1/I5Hv5yrVUFGJ7P7vBePd4sbATNg77wfFMai
	 roDpsvywHNjrw91PhYl6N7MtnHRh9o77444SocSWHV1teiEk0odX5SlxkIr1xbgwb2SyQ
	 lXQjBVRCAccywuillcMzfxh7L7LyDg1xa6+alMbI5tWpNSKR3I+goxUR0eTQMgRFhXENW
	 23fRxI9Pwnb9dXO2nQar2hBSxmCMGbX1+5RGfWWVlPWDMfFqLhlTngvdJGwTlHkzFRBHq
	 Auk+oeBHbFqki9w6WeIy0g31IHb9by6PKYhw0Udqn6et83L6gDxUHF2tm8fQNmuSw6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150847;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v9K96QHoSEHumlsWWYX28s1Kz9lQMGPNxWi5rSMwtBE=;
	b=Lqy0Tu8NBgMNnGYpJ90kbYZaXwuOO/n2Gn4ogWHNuAyG3bLqEAw+PJtp8oCZc45Mkgnf
	 IO97Y3Lz3dHtxP39yZ3m92fK5YxqWdd4E/QzDjXnP9n+zF4WZpTpHFMnpXDEg5WGhOfpT
	 bk266v3/No5qGGqAl2vLcjQ+lrTi6svnIyOnCEKrW9TsqKCYOHHO1zrwnCQlkL3NtUK+D
	 NMk22IViZm1dX4yqgdWIgTkg+oyCTjECUzJxIYo+CqlRof2vwaQkRvjRxwAD6BbBtmvar
	 ATzjZWT/XN6+NRmZc5vUwcSJw0rk5r42sZZcui6ekm1DMJxs9F8XXjifpqtHp320+gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORH1apQP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C57260739D3;
	Sun, 13 Dec 2026 08:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORH1apQP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150847;
	b=iji8jn0HGYhbDNAopWOq2hy1jOZHGSZnaKW3sDyx3ELfU+rzZKVmtWAc8Eb8cARDfekz
	 m5Bgm5OtBgQdIw4UjyIi0nrKn71qMSAzM6Vw6Ph1ecq7lJ9cZ7ErQaJX33gypa90OUZFd
	 Ki8ldS58w7f4beFM3NHmYWPle8F6w4FICwjOmsFhzaAfGo8ZI3CTQuuNnG5Al/fH9hOd8
	 0GSUxGwN3ZoXM5X3VnqtNvyx/PPUIFJCmDmnJcq+Ah5zElU0cErVcI4etyi9XTK/FUYhe
	 UOU6THjVCxaKQDpxyH84S/NV3U7K7yi4JLzkKtm5LQcDYDKwMw2cs1pTTjw5JjLfFLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150847;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v9K96QHoSEHumlsWWYX28s1Kz9lQMGPNxWi5rSMwtBE=;
	b=Z8+/8k+UsbEeXHKXuOHXDizsqD/Plr7RoceJwnPJE/3n6OwY4wbliLSjtPvJF9tP7gMg
	 KP7S+N7N3nI2LhwIWvNEiuT9tyX/xJEBM82oLo7vrg8obHum8vUohsYDkNQbkVMzfVhdk
	 sK7CXtqctnWtBEO6hR9qlYqn1mzMrKsCLNRwBGHmNaNvuaGHOIx46Lx1z5fY8D45Kh+s9
	 2UZAITjAbN8IaYgklMw02BwjSyL2AM/2lnfHqcGgQDzPsDDSaZXcjhMPEjYqMwzNn/TMN
	 48aJZlVn9Ki12k2TaYKl64r6gzwmTvS+uQhLdXAHYw9sa8fa7PD2g5lXLho/quulQ0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F78D1F01577;
	Sun, 13 Dec 2026 08:34:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150847;
	bh=v9K96QHoSEHumlsWWYX28s1Kz9lQMGPNxWi5rSMwtBE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ORH1apQPyYj/E8Rl27kyPCBxjZYwvJZ2EgIAjSlWo7YMjqJhpgE/4IcDDjtG2DaXl
	 MFrD/MdHSsNHA+IfxsstwK85SnJqloJ9JAs9/s6x4AVJ1Pan4hwTUzQxIvmieDDRR6
	 5MnQ7BZ61/IDMQ70fWZJOZqAjiSQYLcqw9UwDyE+CzNgG6+trSHRvm+X9r6WCsn0fq
	 FOys6blz6rz/AX3rn6BIgLS4IbXR8da3byfmqbiIxWI9r0Vp4/Sip00Ar9z4aQiuRE
	 phoogwKkAqn8UEI6y/GWRCRYrWqXTOhN7b+Rk4kd+3QBNMObd0PRgPT8bxig73fs58
	 H78jTfpoiz01A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C1C053329;
	Sun, 13 Dec 2026 08:34:05 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:07 +0530
Subject: [PATCH 5/7] usb: gadget: udc: Add usb_udc_vbus_handler_sync()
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
Message-Id: <20261213-aries-usb-v1-5-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
In-Reply-To: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150842; l=2320;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=SHCj5rttXJICJ2g0EHiVqU8VGJWlBk6+QzYqR4BUnMI=;
 b=gGi1Zk+4lsFQGVDdetOX5LpHAe66p3PWzr34UHD5YHsxYmHATykhjSiAtc0L8iPF8Q3llljwd
 Rn2t+0aMZj+CcbjeP3/FBZPI37WzU3lXP6eMr1vhrWnQ4/LTlh3+GfA
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

usb_udc_vbus_handler() defers the connection control to a work item, as
it may be called from atomic context. A UDC driver that is about to
stop its controller when VBUS goes away can't use it: the gadget
disconnect may then run after the controller lost access to its
endpoint registers.

Add a variant for sleepable context, which updates the VBUS state and
connects or disconnects the gadget before returning.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/usb/gadget/udc/core.c | 22 ++++++++++++++++++++++
 include/linux/usb/gadget.h    |  1 +
 2 files changed, 23 insertions(+)

diff --git a/drivers/usb/gadget/udc/core.c b/drivers/usb/gadget/udc/core.c
index bc48d0479ff7..6bbcfa3263bc 100644
--- a/drivers/usb/gadget/udc/core.c
+++ b/drivers/usb/gadget/udc/core.c
@@ -1193,6 +1193,28 @@ void usb_udc_vbus_handler(struct usb_gadget *gadget, bool status)
 }
 EXPORT_SYMBOL_GPL(usb_udc_vbus_handler);
 
+/**
+ * usb_udc_vbus_handler_sync - process a VBUS change before returning
+ * @gadget: gadget whose VBUS status changed
+ * @status: new VBUS status
+ *
+ * Use from sleepable context when the UDC must complete the gadget's
+ * disconnect callback before losing access to its endpoint registers.
+ */
+void usb_udc_vbus_handler_sync(struct usb_gadget *gadget, bool status)
+{
+	struct usb_udc *udc = gadget->udc;
+
+	if (!udc)
+		return;
+
+	mutex_lock(&udc->connect_lock);
+	udc->vbus = status;
+	usb_udc_connect_control_locked(udc);
+	mutex_unlock(&udc->connect_lock);
+}
+EXPORT_SYMBOL_GPL(usb_udc_vbus_handler_sync);
+
 /**
  * usb_gadget_udc_reset - notifies the udc core that bus reset occurs
  * @gadget: The gadget which bus reset occurs
diff --git a/include/linux/usb/gadget.h b/include/linux/usb/gadget.h
index 8285b19a25e0..74ccce505ac6 100644
--- a/include/linux/usb/gadget.h
+++ b/include/linux/usb/gadget.h
@@ -980,6 +980,7 @@ extern int usb_gadget_ep_match_desc(struct usb_gadget *gadget,
 
 /* utility to update vbus status for udc core, it may be scheduled */
 extern void usb_udc_vbus_handler(struct usb_gadget *gadget, bool status);
+void usb_udc_vbus_handler_sync(struct usb_gadget *gadget, bool status);
 
 /*-------------------------------------------------------------------------*/
 

-- 
2.56.1



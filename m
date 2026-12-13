Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150784;
	b=QWegOe2PKBU4KGvaT4xE5DaJgL2yfpKAlVtnNwhj9ppGG7svkr226SuVIrrPyvcwmGl1
	 roDZKmM2V5V/nDJnhw4CPnT+j8AF2kgb3JA4Mvb2NqPJFla+/KTYQvncz1W0x34fW3Y1J
	 Q6jRplVeFAS+8bdrKaYHNgqM7uORQiLS+4wQDD2APSDa8e4qqf4snuf8hW1bL8kuHtPVF
	 64rw+C5aEzX8MTZUXOvGml+PE/dYwwy0m3ODDhdY7keW8astQrkJWsxyBIjQkR46NEUgX
	 kluLGqlVioqMm46lXkzxbcbr+57z5YDQd7IEXAwYHVEXhi5cfYnQ9c/n5tX5VsRP6uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150784;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+Ma4x9/1dPNICHjGVO1tT9G7iOjhxQu8dJIXF71r3/M=;
	b=qlTgE9d7eYjrmlJ/cgzY1FNUVFjPVxpR98UwgE2i7AG1se0kKDzi41I2i0rEHHYFVK4f
	 u1m+IKzWHVcckDqFDq3punOXn8p400elzh4IN0K+aKOSfEkkhuog9aw09QyJedzdecJAz
	 avUpyGzP8NrGZzSc7uNrY9L2AKUQlw/7n8mkzmGsXzY2jftAR3mlP21PIKhPDzc0nj4vq
	 tWJOpyuR7EAq7psquGqlfLjHGsp9nOFfgc6Yv6ZUthWAZ8VEWlKu2hYGFsp200JsWv/BW
	 vb1yQL3o7d2oPy9yyeaiSJ+Vhcrniz6h1vo/Z4i2vefhxGtXYH+KPznWcnFLJh8NQXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQqdf6Be;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74446606A684;
	Sun, 13 Dec 2026 08:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQqdf6Be
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150784;
	b=jJEAdEK45RloQaXr1n6Q46hetLnn23hIwLctGpMkUfYegTnXaDTELJjf4r8QYcPDY+S6
	 QyskNH1Zs1wJ93YItXNvHg3ZApg7QQifUsXEqu10J/MjtlG5SX2qyyh/eW0pFoZGGkPqg
	 IMLATckmzOmYvCd+7lxzXSq4afO0TJp7WDF+GdpDEyKbkpYKswG8VNaeeusbb1bwjQO4Z
	 aUOHHp7mEV1zqoDUjj4QzAnHGajAcx1kiOtKLKirYWi9RuofX5PS3XIAPITf04I4NOohx
	 SmDFU6o06oAwAXaWzFqLri1GZ+FUrR/KNwObHUhbkxUc+eaOW2Ax8ofwKLaiKrwdUqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150784;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+Ma4x9/1dPNICHjGVO1tT9G7iOjhxQu8dJIXF71r3/M=;
	b=HZow5PAa3e8VKA2JXjje3NK7diQ749JzQcCFMCYJGUGfQ8L+qbjecT462BrQwhuNOBvR
	 GT1iPiwV+uXyKqqi6u4kNt8xZn3LZBtfhAT5CVdAs6/o13yAj6htYcBE+dWEPb/Mw0ro8
	 EE6AI4vYv2pHQyf5D53lIBEd0XKsDMlKQyZH5kSvG9BOJw8YJiVTHI5yWEHhBS3G2BLxr
	 y6gxWFscKPdskstd9HaOwcfdUCJia3vKzEQ2LHrOA3x5WRHQL/Mau31ttcvLhDhafOIOK
	 DYxQaxyXRCrpzD2lA6LBHGtJ0Sas1SPN+ayHWA1F8ivUVI6uqbqwZ4yRUrajMLpoKAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D36F1F01569;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150784;
	bh=+Ma4x9/1dPNICHjGVO1tT9G7iOjhxQu8dJIXF71r3/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RQqdf6BeLnF9QnhEaXvSWuN4xZPB0u042IM5Vp1fG8cUGIC1G7W3oRl9KXB3WL/LC
	 LKeoolGaKX6dxSvpHsgKyKz0EXQLW9B7iN9T2h98UAWBN7EMvK7NhXYIUpbOpKgdYv
	 RVp6Tp/kjzTnp007p6CZ8hAzMdVHJ9MUHq9xFoXQG2Xqq45pgAEpc2tSF9KfchBT4U
	 sQFRhOrl0ZLBnswPxasDXl+WS4/TyRzfQfDVmyo+C0ajj5I/fJQkloCsQyYn47PaF/
	 NULU9O8B3V9cMXxsCJZXpcw6f6EsacwGUNeK7+BkkmSWuyUyk3r5w4uggz2b766cMZ
	 TdGBHcns/EbGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B2095328D;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:02 +0530
Subject: [PATCH 1/4] mailbox: mtk-vcp-mailbox: Clear the interrupt before
 delivering the message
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
Message-Id: <20261213-aries-vcp-mbox-fixes-v1-1-1718fed60012@yahoo.com>
References: <20261213-aries-vcp-mbox-fixes-v1-0-1718fed60012@yahoo.com>
In-Reply-To: <20261213-aries-vcp-mbox-fixes-v1-0-1718fed60012@yahoo.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jjian Zhou <jjian.zhou@mediatek.com>, Chen-Yu Tsai <wenst@chromium.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150781; l=1573;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=htCOc2+yAX30Gsv9MiFZFqenAeZvAE1aJJhuOG6qPh8=;
 b=9KT4+F/5vHNHPEg8yt62Rl59JwGyvqoG1C8rBsfjMz1K104fc5x7a8O+2OYlvEgZXGNpmak70
 EEkFuyjJSnwDFUGPglzQdMcBb8RkVBhfMxiXWnIVNW4MF1f53tdqjkP
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The interrupt is cleared after the client callback returns. A client may
reply from the callback, and the firmware may then answer on the same
bit before it is cleared: that interrupt is then lost.

Clear the interrupt once the message is copied, before delivering it,
and don't deliver anything when no interrupt is pending.

Fixes: b562abd95672 ("mailbox: mediatek: Add mtk-vcp-mailbox driver")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/mailbox/mtk-vcp-mailbox.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/mailbox/mtk-vcp-mailbox.c b/drivers/mailbox/mtk-vcp-mailbox.c
index fa1f7117393b..0732767b906b 100644
--- a/drivers/mailbox/mtk-vcp-mailbox.c
+++ b/drivers/mailbox/mtk-vcp-mailbox.c
@@ -34,14 +34,19 @@ static irqreturn_t mtk_vcp_mbox_irq_thread(int irq, void *data)
 
 	/* get irq status */
 	priv->ipi_recv.irq_status = readl(priv->base + priv->cfg->clr_out);
+	if (!priv->ipi_recv.irq_status)
+		return IRQ_NONE;
 
 	__ioread32_copy(priv->ipi_recv.msg, priv->base,
 			MTK_VCP_MBOX_SLOT_MAX_SIZE / 4);
 
-	mbox_chan_received_data(&priv->chans, &priv->ipi_recv);
-
-	/* clear irq status */
+	/*
+	 * A client can reply as soon as it gets the message: clear the
+	 * interrupt before the firmware can send the next message on it.
+	 */
 	writel(priv->ipi_recv.irq_status, priv->base + priv->cfg->clr_out);
+	readl(priv->base + priv->cfg->clr_out);
+	mbox_chan_received_data(&priv->chans, &priv->ipi_recv);
 
 	return IRQ_HANDLED;
 }

-- 
2.56.1



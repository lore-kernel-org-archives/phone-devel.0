Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150785;
	b=pwEDqooJJcs0gfrAt9K1R33yTTU+WF0P98wT16awHUxCLKf7YNOwdcW4G8WCcA2kVBvl
	 PYlbKX/6VL5x5UZheZRuTU/dyulb9zbn/rSKaJwJUTsdSxGLfnyOHn0aQbUZOZMmSSrKB
	 lHQ85G9x2vn5P6I+GjmgW78jfovGzmiZjms3JToaS8dRxNg1wFsE8xO8kQVtHxOfjER/Q
	 B1TttsbrpAqN3GHAmZp1I5AN15jzcMfdayR8wBMB4/yfaFLf0tG9uiwEY2yVq9Io1YQ5P
	 mKcmE2T8m9GlWvT4s3xnH15S3zlUZDJJgKEv7bEOZzQlMS6S6gIdoLs3ooA9hSk825g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150785;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G0tv4s+f5eYJKjMNevbHrAIzNg3S+v37UMWe3sPntOg=;
	b=WJmwELJ9KAJcSGFSpEnZwJfTQR33LmqBTGj5yEAe3lJpC1i1SKEL6d5+zmi97hjHHLb3
	 lzAn7HZH2h0a/P1CepCP1Sih/wktQH7n3JEgkOcfLurWmqfkgV9lFzqUmwinccT5j734a
	 BcXZAhJPbF8bY19Nq7RCmBVTmemeXN6Pw65qtpSIZpu+/eHhQbzV1vz71Iz/iyQC0nhHz
	 EtCuUDeAFrEIiSzTqIrPp7vxabu6NxyffRqQ0tu6H3MxOcgV1PXFDNyP/NAFCihVGNoac
	 rNI9StCChGTK1OHbCbrKG+YIRn3cpl+y3cPtA5OEV3xAGDzWySU7LbSqJFbobM80EUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ic1Gwjdf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1AEA606A6B8;
	Sun, 13 Dec 2026 08:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ic1Gwjdf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150784;
	b=pVVdjexEwAVujovy520HVo0uP5qIJ8cUvw/Q4XiXCYAOzuBDGiyRIxUZ3ThjDlAmLoqz
	 n0LDLw94I2Xu5Ru+fX9Dpa83Iph+2D22uzufLQwYPsQqbkMx+amziPrwvOiiO9gyZtoRK
	 +dchP6OJ+FwBDvWzELD6CEwfCIOv3gp+95xM8t6hzBs7S7bpSZm3js++k8A2+q+4ero8s
	 yDtag1FjlJYL7cKmPCd1BTLxetJwduvUPn1UrbMb5kYtbqXLhSHzVq8kRLBXHBfHS7K2K
	 2QH1wrKoffGtHZfL1LeSrBEZ48UrM1atTvegOaaARBkEbUItPc1rvXpOEX8/s8x+N4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150784;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G0tv4s+f5eYJKjMNevbHrAIzNg3S+v37UMWe3sPntOg=;
	b=gXj0AMXJ/lMGE8bAtfLGQuZJqWDKWEvAh2vq+Px3DdcwLjKhwHi9ZypGyPuZsfpHePOk
	 x9kJdMIJ5hpCOQ3YfWmDk40L+8pEx67GZ/7atNZojrwlDA0eWx7x0DVjDZN8gChwxWNGq
	 wSPd7GC5u7DXqlZ3U8X3eN4+uHe9fZ9Jk6mg6eQsGHQnnmtLRaG0+f0RuxJ2aghcTe7RS
	 l+n4vWouzRsbiupXEOAARtrMQEHzc230ucI9gWRZD4qvNIOV1w98U72F2mraCkg2Pkvgd
	 4JvXuqhMDbWVxgtKOVrSwFvGayZJjbflkEkKw+eci/Drk/iuNAydOGtBIGUxrZ+djqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27E3A1F01571;
	Sun, 13 Dec 2026 08:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150784;
	bh=G0tv4s+f5eYJKjMNevbHrAIzNg3S+v37UMWe3sPntOg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ic1GwjdfHK/BWcW2RRklLmY5+FdAHC4m7QrwQ4VcmHH7RVbRcIB6yHtNt5TWvYShW
	 5y4eHkEp6CLKImp0hUCbP3SAfkluxh7O6pyVRW1NVorE7YaJ8QnpPj61UlPShwOu5S
	 y8oRtsOpqE0g+00MdTqgNZoud2mWWTme71ZEQFZc9NX8vGI+i3/0oiTkLo64J4WVmc
	 wHVtohPpaItrLgvkUM5mC3CnrUEl40GjTjOmlGre39rxn1PvqEoJ41YNhcR6OMTZ/7
	 nLzl/8DIgqLdf1ChWMkwLB623T2hYb71tlEZzdaBJSaPzwCryYEKTCQPSDXyeXOYo0
	 0fqO7LYdUWjrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A7EC353298;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:05 +0530
Subject: [PATCH 4/4] mailbox: mtk-vcp-mailbox: Enable the interrupt with
 the channel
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
Message-Id: <20261213-aries-vcp-mbox-fixes-v1-4-1718fed60012@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150781; l=2384;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=QAECQpiqdXmNVtL2ucAnDfoMQoaSjOoYZn8eGPvOUhY=;
 b=btL0MYlovLC3lug4AA4MarrsT60firMQ8fc8SXaQLmXS4svZgi4TcbDVNCQNRb3EtYFAYLxFI
 E5gVDC/N9+2BY9XppvWg4cZEi/VkBUsEA1S+N/84T4qxoou8qhpzfRG
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The firmware may send a message before any client has requested the
channel, which the mailbox core then delivers to no one. Only enable the
interrupt while the channel is in use.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/mailbox/mtk-vcp-mailbox.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/mailbox/mtk-vcp-mailbox.c b/drivers/mailbox/mtk-vcp-mailbox.c
index 8c04b36aba98..10f815f62ba3 100644
--- a/drivers/mailbox/mtk-vcp-mailbox.c
+++ b/drivers/mailbox/mtk-vcp-mailbox.c
@@ -21,6 +21,7 @@ struct mtk_vcp_mbox {
 	const struct mtk_vcp_mbox_cfg *cfg;
 	struct mtk_ipi_info ipi_recv;
 	struct mbox_chan chans;
+	int irq;
 };
 
 struct mtk_vcp_mbox_cfg {
@@ -95,9 +96,26 @@ static bool mtk_vcp_mbox_last_tx_done(struct mbox_chan *chan)
 	return !(readl(priv->base + priv->cfg->set_in) & BIT(ipi_info->index));
 }
 
+static int mtk_vcp_mbox_startup(struct mbox_chan *chan)
+{
+	struct mtk_vcp_mbox *priv = chan->con_priv;
+
+	enable_irq(priv->irq);
+	return 0;
+}
+
+static void mtk_vcp_mbox_shutdown(struct mbox_chan *chan)
+{
+	struct mtk_vcp_mbox *priv = chan->con_priv;
+
+	disable_irq(priv->irq);
+}
+
 static const struct mbox_chan_ops mtk_vcp_mbox_chan_ops = {
 	.send_data	= mtk_vcp_mbox_send_data,
 	.last_tx_done	= mtk_vcp_mbox_last_tx_done,
+	.startup	= mtk_vcp_mbox_startup,
+	.shutdown	= mtk_vcp_mbox_shutdown,
 };
 
 static int mtk_vcp_mbox_probe(struct platform_device *pdev)
@@ -105,7 +123,7 @@ static int mtk_vcp_mbox_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct mtk_vcp_mbox *priv;
 	struct mbox_controller *mbox;
-	int ret, irq;
+	int ret;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
@@ -138,12 +156,13 @@ static int mtk_vcp_mbox_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, priv);
 
-	irq = platform_get_irq(pdev, 0);
-	if (irq < 0)
-		return irq;
+	priv->irq = platform_get_irq(pdev, 0);
+	if (priv->irq < 0)
+		return priv->irq;
 
-	ret = devm_request_threaded_irq(dev, irq, NULL,
-					mtk_vcp_mbox_irq_thread, IRQF_ONESHOT,
+	ret = devm_request_threaded_irq(dev, priv->irq, NULL,
+					mtk_vcp_mbox_irq_thread,
+					IRQF_ONESHOT | IRQF_NO_AUTOEN,
 					dev_name(dev), priv);
 	if (ret < 0)
 		return ret;

-- 
2.56.1



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150784;
	b=ZQ3EuRl1Lyf83FvKvXQwADPmSd8ZR7IhbEfnmMjl4J9GteXRYeLi/8GD3GG3MphndAhl
	 DdlaAcAAkmWEQd0WYjHnhkZsdMwvGz09i2pl7Eb2pPOTOpdV0LRfzldOMLChmJIRfgWqV
	 kQ6rv/CY9ichNXSc3NlLMUWp5h8Nw2BbcdCVbDOZEN74P5y2UEMgtk+AQbRGbHGUWPxWh
	 348AVhcdXiImf3X8qeijaOCBzUuO1b7TUY0IX6IUR7p2m8Pgmy6W7ASZcuYcJnKsJBj29
	 WkQ08atBIuATI+EEADLFe+AbfXENjKU5raUAi4qhfK62d7kqaxbSQqpkGYaD5xswSmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150784;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CDXlrQeGQBowGbshtldBlCcAlvP80/2blqyiT3sWdMY=;
	b=KB42ovV5U2bKdpUaConrArmTTzS4w62bPOvwOR4wClUhhP/GSUtAAnsaAYwWp7jAl+l1
	 QMr5JlQEosUKbHMO/h1FX0yMKmGWPKwazTQtYpEXLQg3ASw53aZePTYiMLCwSNKxW+dhF
	 59962dfyC6NQpkbUgsB7VYFG39kYmGfhepK7o7zw3Mgkdz6Il8HNfP8FZ+HYSzUzoanP4
	 TxeqqMVhyMkwYnKKPM1w2q9b58T0THcey3AP+9t9qi77h2BSk8HGgmfie7t6/Me9DyjqY
	 D9uj7p+WXz0SQv5bYO8oMxK81VmeanDbDJHkJh9NaqTtGC/3Vfcvh8kRBeRAOPBtrRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUtyBKZL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2D8606A685;
	Sun, 13 Dec 2026 08:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUtyBKZL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150784;
	b=Ffqapy75PUZGXEuu1i2PqWp/CudrulaQDIelQOQns1zUBVfw3DaOwKzIxGTPnledzMtd
	 /YJbIV7wQYOAyAv0pmm53/gM5LJ+IIPbHsYI3oDf9cjb7VCRGT2dpWRv4MXQiOxAFQFOC
	 V6C2sDbG5/SmiB0p0LeORAXo0tWrTAt8P9quQ0mCaTTiYXBmQl6SrHrqjZOEPwRZzSViq
	 vzDSrVF0EZla2o+vxd3WPhZiIPvKvJ6+E2haouWdzIAw6jCMDo9tFlO4nhlP8AeIn4CXe
	 bAxsB9OFljWw4VVPSwYcIKWzA+hHSW0f5sB9X65Gn2KIK6MqrLmg+ALqQ2wRyBgkSPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150784;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CDXlrQeGQBowGbshtldBlCcAlvP80/2blqyiT3sWdMY=;
	b=1X7wpPk9IxXS84xBuBXc92P1xZk1Mu06DEQhpzb+tQ93QW5iz4RF5rjLy7rzOVSBTzXW
	 36IxgSZ2jNiTde/fBX9YaSBTsVzGh5mSwbcSqnowMN+YS2clD02Q8zZQ6MFoYjIGXBIYC
	 OfSvOBFcmC7ec5sCEAah6datG83LIrGrTn0WR/kHs6UzX/PBkim6t+2I7EjjvjHYDE6OI
	 lb/Zy22zU6iP7Nxg60HtpG+v0aNea+5z3oWiPON4Akd/UMNB9HkqjokTMpepNtYQVySYV
	 /xydtmTV1MGm7hvCDkwsHohI3y/Ui5CVRc1etslNptGipkNMAHZUrY9sgURcTKf9tQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB1C51F01577;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150784;
	bh=CDXlrQeGQBowGbshtldBlCcAlvP80/2blqyiT3sWdMY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mUtyBKZLG1mgxUiT/VG6RQ2J/YligeMwv5j+pHMse4iOXaL9LtC4spTF6vBxAYfEp
	 hI4ZtGQpA62qIk4dcbvQRP78o3ZSAMYEBJ4fMd1XLrSIz7zbQGOc6gURkyGspc7yGX
	 YOxiJtAE2qMBG/PmySm8m7Y/Ccbitr12tttUI5/xyzKS7ii4CDpPmfEhPNlmmlW/2T
	 fviiqRjaT4e+oQnOhbZQomZ4e6fn8gCgh/lRfrEu6K2EiqVs9Ts7Ytcky2iRjdKXFq
	 wAnfMKL+4idF7ljvsvNOHWS3pe7E1te98WQ4raQ05ujlGMP5PzcoCt2iCOPjRB6KRw
	 tPob81FW0GTOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49ED153289;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:03 +0530
Subject: [PATCH 2/4] mailbox: mtk-vcp-mailbox: Fix the message bounds check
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
Message-Id: <20261213-aries-vcp-mbox-fixes-v1-2-1718fed60012@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150781; l=2541;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=FdVJUvvfI3dyFeaJQ8XCqL+cmzBl5eKi4IcPMT6HK8E=;
 b=haczwWDdXtMAyDEgrFZy9osbtLt1hdxpBS+awTJcop/TLUhoqi4i5LE13Fov1qd9HQFx8uJeO
 ZdZNFh6l/45Bi64P24uXhmq34W7TLdwxHlKxPmEGDxokrVxQ+WwyDlp
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The length of a message is in 32 bit words, and its slot offset in
bytes, but the bounds check adds them up as if they were in the same
unit: a message can overflow the slot. The interrupt index isn't
checked either.

Check the offset, the length in bytes and the index, and document the
units.

Fixes: b562abd95672 ("mailbox: mediatek: Add mtk-vcp-mailbox driver")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/mailbox/mtk-vcp-mailbox.c       | 10 +++++-----
 include/linux/mailbox/mtk-vcp-mailbox.h |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/mailbox/mtk-vcp-mailbox.c b/drivers/mailbox/mtk-vcp-mailbox.c
index 0732767b906b..e4f40c963384 100644
--- a/drivers/mailbox/mtk-vcp-mailbox.c
+++ b/drivers/mailbox/mtk-vcp-mailbox.c
@@ -66,10 +66,12 @@ static int mtk_vcp_mbox_send_data(struct mbox_chan *chan, void *data)
 	struct mtk_ipi_info *ipi_info = data;
 	u32 status;
 
-	if (!ipi_info->msg) {
-		dev_err(priv->dev, "msg buffer is NULL.\n");
+	if (!ipi_info || !ipi_info->msg || ipi_info->index >= 32 ||
+	    !IS_ALIGNED(ipi_info->slot_ofs, sizeof(u32)) ||
+	    ipi_info->slot_ofs > MTK_VCP_MBOX_SLOT_MAX_SIZE ||
+	    ipi_info->len >
+	    (MTK_VCP_MBOX_SLOT_MAX_SIZE - ipi_info->slot_ofs) / sizeof(u32))
 		return -EINVAL;
-	}
 
 	status = readl(priv->base + priv->cfg->set_in);
 	if (status & BIT(ipi_info->index)) {
@@ -77,8 +79,6 @@ static int mtk_vcp_mbox_send_data(struct mbox_chan *chan, void *data)
 		return -EBUSY;
 	}
 
-	if (ipi_info->slot_ofs + ipi_info->len > MTK_VCP_MBOX_SLOT_MAX_SIZE)
-		return -EINVAL;
 	__iowrite32_copy(priv->base + ipi_info->slot_ofs, ipi_info->msg,
 			 ipi_info->len);
 
diff --git a/include/linux/mailbox/mtk-vcp-mailbox.h b/include/linux/mailbox/mtk-vcp-mailbox.h
index 16e59d6780a7..8366b47a30ef 100644
--- a/include/linux/mailbox/mtk-vcp-mailbox.h
+++ b/include/linux/mailbox/mtk-vcp-mailbox.h
@@ -11,11 +11,11 @@
 /**
  * struct mtk_ipi_info - mailbox message info for mtk-vcp-mailbox
  * @msg: The share buffer between IPC and mailbox driver
- * @len: Message length
+ * @len: Message length in 32-bit words.
  * @id: This is for identification purposes and not actually used
  *	by the mailbox hardware.
  * @index: The signal number of the mailbox message.
- * @slot_ofs: Data slot offset.
+ * @slot_ofs: Data slot offset in bytes.
  * @irq_status: Captures incoming signals for the RX path.
  *
  * It is used between IPC with mailbox driver.

-- 
2.56.1



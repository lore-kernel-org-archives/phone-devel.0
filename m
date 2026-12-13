Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150795;
	b=MbsCXCBe9ChuEQQu7drPwEz9egZposSbEJe3oGdiEnS5seRvYRlMvwpqSkBQUeto4ANk
	 5MkCyq5oG+pE50iE55454F1gL/2ElpGY+T16XOEOkF87g9ifH3AV8fvmE8Nc6JR0cY1by
	 UdfciJsSWR3DEuev+lfn01oj1pAvlCE2urMRnB5Mq9O06/a733viwUUTR9rv+Ne6TfMTJ
	 oiJq25dKogvlxWbsBSpHLZZjiYKkrvzBdyu7f1U6TiXjJdyFrBzl95VlQLIP8p+dXu/fj
	 8g8ScXCYi1zlpTXomuvvnV5+4wdkyNpUn+NnQfQpzZLN0sjw24qPd65nViMnipznttg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150795;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xcWX0F6hesfsDZ4PUs8xHG4G3ZFdy4doFelnYznGWyw=;
	b=XyESfYGz/2wIakCCEF0/UZIpq4HrRYdtRdGO4H+TANEDnV4m7Xwlsw3rlCbYUbfoQK65
	 E9col3Y5bRaYX+B19skKy83tShmNVFUupC2AGqBOU3TU13GcTBCUruNzz6G9ueXg2Ea1q
	 LKChnv7dpqcFQfZ/Ea5HRFPZJQ4vuR55ViY4kjnzEd+5DeDGenpqDtkTZPt7QrKmpfKyK
	 8NrdSJtxGFfr1LXw9FudJoOJKA6RnCe+3soL1oBq3jnIRHESnNm1L4MqAO3e2w6QpxCVZ
	 xYJnhJ8I5lzDKEig6Srgm6wqtMvRs1S/hIiidCyKsQPJG6dVfrMNaVBL1D3ThBa51pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwWHkRu2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AF660A2604;
	Sun, 13 Dec 2026 08:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwWHkRu2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150795;
	b=TLCMMk2epU6US4Qa4kcfgpESoXb+bI9AnNXJKp09Zl4JsXSSiFehKG6dmHy1OSDt8AgT
	 yhJNLrOGAOyqxoJcOV9NpVZrRIrpG+menApIbLnLj9Fi01xzTnVAwZOXrxEsgXM1HRxxk
	 66LvkCWZuqXEEcoYToZNGHaA7yvzoy6XhptSu6QQIhVx5yHV0dC92psWIiI6FLDpGbbRG
	 yDMpxqC5pqFPF6P4cX+sYD4eKpOfteXrzYtHGPEeJbRQPS9LWu94uaSg+XZRIz0qz8282
	 d9n3Qan23LPeAGS65ErhSsTgEJC8kfhqhwWQAHP4MgXNYLP3p6SrZ+7k8JwIdmWXtmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xcWX0F6hesfsDZ4PUs8xHG4G3ZFdy4doFelnYznGWyw=;
	b=d3FwiKIOreaEga0EtyQhEymIEwQg5dTb1KKyBqzVyvi4lwblDBL1Pu2SSiZuFelIIy4d
	 x+U7UDhYpwGd2cB0jBWQnyPcFdAnGKSdid0wWDX/8+XRSn0dFQPzDmqT/0ZAvN0kaCfIe
	 yaE9n9vZJX/mj696BaUkCxr9CZnbcU+YaCe6kObWMfTGB8ahlUeopUEVxmSEm++9Doey9
	 SMQukhfh1CA+r3C1nWcZIA5IQp7Bwsku1Nrwygi+yemq897x1hHF/mtKNMikjCu40S75v
	 Hu7NQRO7l2U/5MgPJZaZrWL3W25Nbb0j2Sy57SXlchpPKiG4y8jrmdY5mm+tp4HpJBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C54A1F0157D;
	Sun, 13 Dec 2026 08:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150795;
	bh=xcWX0F6hesfsDZ4PUs8xHG4G3ZFdy4doFelnYznGWyw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hwWHkRu2XClJngXuH614qnBOzSSjRX6o1iJfdk1p3cDBlUbkZsaODZsiUPeQc0tZF
	 shVrDN3CvMyIzPKseR2e6CDjGyZNOcFRJ3FFvgkY0BSU5TWxyliwzlMeC7ZFBw8gCP
	 ESjDEB9UmYeGcd4+2lXmCM8O8zG4rDRRXAdQlyyFmA5aLLfhk9Qnh/y6a4Zz9tNhGs
	 iJOe7Sd7v15rj3I8dQRUgCR7pPB7GVbCyuMgmKNIJpwvMqEwIzWPSj1OCv53y++flv
	 lmzGBnonptm1AmSENchRYFtjVBGbckl/P6RDHVWJ84N9dlZeEe3nKNqd35yvmujG85
	 SkaDNcfH4kRxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9ADAE532A7;
	Sun, 13 Dec 2026 08:33:10 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:10 +0530
Subject: [PATCH 1/2] media: mediatek: vcodec: Fix the default encoder frame
 rate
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
Message-Id: <20261213-aries-vcodec-fixes-v1-1-912e71c0e397@yahoo.com>
References: <20261213-aries-vcodec-fixes-v1-0-912e71c0e397@yahoo.com>
In-Reply-To: <20261213-aries-vcodec-fixes-v1-0-912e71c0e397@yahoo.com>
To: Tiffany Lin <tiffany.lin@mediatek.com>, 
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Alexandre Courbot <acourbot@chromium.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150789; l=1324;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=TlM9Wos7pLdbX2on898HgpMhKgPGKK2TF7Zdbsjm1G0=;
 b=4XLyiZ4DIShpqkwPvsyAKSSW0cT6ObE9eyv0yTDYkiWava50TE/sWUC7OL1RjpjAzKUuLZJ6i
 7zlZvp68wqFAoOzr/3+6HjCAZC50wRJ0EqVpflVZj82HO7sHVqYojmF
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The default frame rate is set from the default time per frame without
inverting it: the encoder starts at 1001/30000 frames per second
instead of 30000/1001, until userspace sets a frame rate.

Fixes: 7ee20328e470 ("media: mtk-vcodec: venc: set default time per frame")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c
index 0d4e94463685..f7e3fbe875d5 100644
--- a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c
+++ b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c
@@ -1294,8 +1294,8 @@ void mtk_vcodec_enc_set_default_params(struct mtk_vcodec_enc_ctx *ctx)
 		DFT_CFG_WIDTH * DFT_CFG_HEIGHT;
 	ctx->q_data[MTK_Q_DATA_DST].bytesperline[0] = 0;
 
-	ctx->enc_params.framerate_num = MTK_DEFAULT_FRAMERATE_NUM;
-	ctx->enc_params.framerate_denom = MTK_DEFAULT_FRAMERATE_DENOM;
+	ctx->enc_params.framerate_num = MTK_DEFAULT_FRAMERATE_DENOM;
+	ctx->enc_params.framerate_denom = MTK_DEFAULT_FRAMERATE_NUM;
 }
 
 int mtk_vcodec_enc_ctrls_setup(struct mtk_vcodec_enc_ctx *ctx)

-- 
2.56.1



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516020;
	b=G7vBHmTmKPsINNA54pd+XifOKnQOnILxaAhkrPCyDy3utn+gxFRLrl/0wcBATyc67hMr
	 COi5nHeo0kMcdmmZX7XxrspKEq3nXBjNAnAHz6IJx7bFU5Flq/DKCpk8s84tNHK7eUwFj
	 /oBKRm6SomXTZLHlP9y3PpfwzdPu+dzv2QUezLi/vS5CzBYSlbqxGU1jxoz9XRTXJUlo1
	 O/bxBSL7yNx5Fao6KeRkH6n/0595E5qgmPz0Eh0XRVBEHaQ7PqUBAVu++P9wMLHvX6IzQ
	 8bBzV1UHk5sYEIkwiSOVMJowCbKmVuj4wbCyrJlZDk9aX5CqHbTAl+s4p9tKnG0VZag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516020;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fYtn/Wh/fARr38KKisJA9nlmJnHZvmBawSpiVNRJPdY=;
	b=YuDAbdxve2vcxB9LLSbkQ6c2586D+tM8iT5BVDIS3FusEZJgTf72XRJ5AZtKjZPPnOTq
	 JR8BvUmY86xy/w5tR1gUertTghQVmV2k77NFoxqCNU58mY20Qw1z3zUCVVE9aMRL98gr4
	 S1B/oV7YQc8yRa0SYUIhvF+0cl06Ip7JV95XXHEbGeCFdShX2VmRvsBpz4h8NA1mYHtxv
	 8/cUmFCafUxPil7hzgbHTh1bQQfDYbb0Rb/7skebcwWxJn3yDjXTRjZwzDTV0qtY5Ust6
	 rxJhcpMJ9FuHeHOCA4kT4Msk4W2ReYm72qr8NA/Mr4QID8GtaZBJVVdQvPwhgJlX4kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg8PYRaP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4719606A32D;
	Thu, 17 Dec 2026 14:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg8PYRaP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516020;
	b=Dm+InJqdm4oOATXiuO5GGtZNp4m/widNRCUxv7hEKQeezHQadq4jhAf6McpM3h6ioKAt
	 qJb1IU9XCdoxtBNLzE1LMyopr9wxQh2008t4tiDwIxQnM32av58U9Dwddd3u6NMOftyBx
	 p3g/lRbcjUWcGEsQLEkk4PPcSBkXG1AZoCzJHeRqiHf3y8ke1IDDTEIZYfJpyf+pNUoXc
	 tVYUA02lZRBAVMeKG2i+JdZAEkd+T4Rwe9ybcnVPEiqmsm/IdDlUFWTjI2J0Np1TrsgD6
	 vbJxOnr7hRDyJKtJq+maM3G5ggc4m0YYwisKg9U9gBN6oyA84mQQshTQSHmbTNz+Mng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516020;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fYtn/Wh/fARr38KKisJA9nlmJnHZvmBawSpiVNRJPdY=;
	b=fLMQnV5aLKYZXdvE+kHFsqKaVcOwkt6ImCFLloqs4XnQrZqw+eFEfcRYPnm4MNA+lsti
	 LcqxkhffQJ05rQGftCofThRDEnWgArMhMYRXEPWaLFV0i7nPj4Bdgupswv5sEmEJaAaa6
	 S1O6yZXi/lUc1sDubPajCBThGW/w23yeGJjSXl0TPCBSZMQrdX+FCxb1/ZKmg2CNGmhS4
	 qoJ6KTIN4IeRrACBYTryripB2mNBDaJCXrjCcjJw3hb6W8jdPN7/9XNWfHKKyuSYz/kGi
	 HtysHA7n1cBdPbZuhFwpDHRxJ62o7Cf2FjPoKbKGUb63o7uqw0H5Nbvs2HUUwKk2I9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E68B61F01564;
	Thu, 17 Dec 2026 14:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516020;
	bh=fYtn/Wh/fARr38KKisJA9nlmJnHZvmBawSpiVNRJPdY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=Eg8PYRaPxkf1Bw8dSTGX6vtB/Qgon9M1TND2xPUXvEuPMtm+BrdReAibn4CZU+OHA
	 hAuGmfaGCVpHPYPxia6UeHBA4xoSSA43UqxiITSTpMsIexTyDyoV5hacLs84AuEakT
	 5smrq2sGrkP+LNI5Qa6rwgdQgd68p8cT/LOVe3juvdR/RJU6ozcLjjUFGg2r8/yL+Q
	 ENL5iodxzLhvHtBR+XzDvMOIs7chYByHUmcCS0xUZTPNKPY0Ev06COer1/KdgvlcjY
	 e+Jw/bTO+XN7DdGIS5IOwTbxgiq+yK1eZ1ta+JwYo5DsOC0XJngOkd0P/0QrVG3+WN
	 OYtocNkxKwBEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B12554D02;
	Thu, 17 Dec 2026 14:00:19 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: perex@perex.cz, tiwai@suse.com, lgirdwood@gmail.com, broonie@kernel.org
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org
Subject: [PATCH v2 1/3] ALSA: pcm: guard silence paths against NULL
 dma_area
Date: Thu, 17 Dec 2026 14:00:18 +0000
Message-Id: <20261217140017.38344-2-iasnezhkov@gmail.com>
In-Reply-To: <20261217140017.38344-1-iasnezhkov@gmail.com>
References: <20261217140017.38344-1-iasnezhkov@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516017; l=2896;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=pemQxTEiNMhvINY2sKQNNGcDpByOML0gm8HmWzvrrPA=;
 b=gCbeh1aOd3bm2qPDNb6vpsxrRlwSdUIlrk2/T/Thh6pX+BSgKmXx2PqBOOgZeAMMxY2b/fq0q
 Vllby8l92jYDIXtJb+kA21iKQsSnSSLpT7L8KUZNxCIhYbeIfk4c8ap
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

pcm_sanity_check() and pcm_native.c explicitly allow drivers that
implement .copy to operate without allocating a DMA ring buffer
(runtime->dma_area == NULL). For example, ASoC's mtk-btcvsd transfers
encoded CVSD/mSBC packets exclusively through .copy into its own SRAM
FIFO and never allocates runtime->dma_area; ASoC also does not expose a
.fill_silence PCM callback.

However, snd_pcm_playback_silence() and fill_silence() assume that
runtime->dma_area is non-NULL whenever substream->ops->fill_silence is
absent, passing a NULL-based pointer from get_dma_ptr() to
snd_pcm_format_set_silence() whenever userspace configures
sw_params.silence_size > 0 (such as Android Audio HAL during BT SCO
voice calls) or submits a NULL playback write buffer.

Guard all three silence entry points when neither
substream->ops->fill_silence nor runtime->dma_area is present:
- Return early from snd_pcm_playback_silence(), since there is no DMA
  ring buffer to silence in atomic context (avoiding both the NULL
  dereference and snd_BUG_ON(err < 0)).
- Reject NULL playback writes immediately with -EINVAL in
  __snd_pcm_lib_xfer() before waiting for space or advancing appl_ptr.
- Return -EINVAL from fill_silence() when runtime->dma_area is NULL so
  NULL per-channel pointers in noninterleaved_copy() are also rejected
  without dereferencing NULL or advancing appl_ptr.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Found and drafted with an AI coding assistant while bringing up MT6789.

 sound/core/pcm_lib.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
index 54c100f..641de93 100644
--- a/sound/core/pcm_lib.c
+++ b/sound/core/pcm_lib.c
@@ -67,6 +67,9 @@ void snd_pcm_playback_silence(struct snd_pcm_substream *substream, snd_pcm_ufram
 	snd_pcm_uframes_t frames, ofs, transfer;
 	int err;
 
+	if (!substream->ops->fill_silence && !runtime->dma_area)
+		return;
+
 	if (runtime->silence_size < runtime->boundary) {
 		snd_pcm_sframes_t noise_dist;
 		snd_pcm_uframes_t appl_ptr = READ_ONCE(runtime->control->appl_ptr);
@@ -2079,6 +2082,8 @@ static int fill_silence(struct snd_pcm_substream *substream, int channel,
 	if (substream->ops->fill_silence)
 		return substream->ops->fill_silence(substream, channel,
 						    hwoff, bytes);
+	if (!runtime->dma_area)
+		return -EINVAL;
 
 	snd_pcm_format_set_silence(runtime->format,
 				   get_dma_ptr(runtime, channel, hwoff),
@@ -2309,7 +2314,8 @@ snd_pcm_sframes_t __snd_pcm_lib_xfer(struct snd_pcm_substream *substream,
 	}
 
 	if (!data) {
-		if (is_playback)
+		if (is_playback &&
+		    (substream->ops->fill_silence || runtime->dma_area))
 			transfer = fill_silence;
 		else
 			return -EINVAL;
-- 
2.54.0 (Apple Git-157)




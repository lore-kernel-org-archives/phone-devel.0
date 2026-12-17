Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516021;
	b=IiYxOaToR2qYrU6P6c/E+3iBhGSRQJf8SVDVgjCcwa2iawtQ3E3dNndWkTOh7TGYmC0c
	 xgquWHhjC5wPOJnQhT9Q4876pVgeFLtf42oaKKN+fa/jdtIk5F1XPStRKEYc72oRnCWId
	 DEukzt1yOxK/lklRoiISRd3owa5aYpwkbpTksxvbO5YQU9lbZ9Zg2pbwigIJVS+CC0weA
	 MCXG9jwDuOYjYkKQCIjqhZormU+UpROELVfTsB52eezh7s44TVXvYKlpPR7OZxlNhDD+Z
	 bLmslDRTLT1y8p5otWQTfFObKkx8KZ07ywbTmj4dHWBy0Wcx9+r5Q+wHH1ilNjia7vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516021;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H1ZUrF9IVdbVgbblpTigipjrMKcx97HCORQiQhhS6as=;
	b=s5vAerNi0ozzxZitL+QqufVrhxAJ6yx0r7+cVbCbYRL/vilb6s7FVutaKpbgVBwkyL34
	 S90Ckwh6Us1Nrj2XA5VJKEfcJfl+zJUf3rVo95ugLhPytf497AwFUc9TO7RCC6pLft6MS
	 PM1VOdf7FO/qArR2H5tJLIXaCkhnufY0ft8eihvpBmyGmPtwfCJ0Xt6EiuBZFHc5lVB0G
	 8SxsMwLQkkqhgprovRUthOzXs7P8HTVma+LpwELKwvTtgktLESK8I3DXkFu0EBYhHZApw
	 zfn/QsCK6vlrmJXcDf0HoKMXB7U5mR0xNfZtASi8rOWrRtX3JOjw/LMp/Z51gyxDLTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYctJNQR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A917606A682;
	Thu, 17 Dec 2026 14:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYctJNQR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516020;
	b=jSaGxy+hDwhcRVzcI50y+N4xv+lyT9FJwYAwMn1iLXKoWZX83uFG49tpx9shFL5u04M+
	 FTNYfXIDLn1iesxXUzBRcHV5ol30c12hXipYNjbbLonkjvrtSMzDLhWaNlZeMtzFGYPoQ
	 UKP9Lgd2lM5T5KODCv+bURmHOdC/P2MPv7v4Hp1ENBXEv+pSJ0DC+iN0221t+5cgrrBYQ
	 JjuDpuiX/B6IQqYdPqktO9Sf1CYXg5BGJ9RtQRcaQ7N2xnE7uTgebArdrk8QLkGYsVSzB
	 ZI3tAMe15rnn811FE3yqC8xNsaOM+BudHfJClkzf9z297e0HSRfhmxaOaQCXd9LGbkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516020;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H1ZUrF9IVdbVgbblpTigipjrMKcx97HCORQiQhhS6as=;
	b=tVlEohcbhZsr6dV9jYaz/WYQkUbUMl92hzxaD3sYV78uddQSLNsGxLprUn17Zil9Lhwd
	 XfYU8YdR/rlSfsnRy7YwoBE/Q5xkDvT1Us59+v9iA77TeQozRM/UqdSPImfJiROv5DdUu
	 UORWpC3p39X2BxJ3Oq9x2zdGCjwrmBufyZk/LL28bH1R4BU65yb3z/QtxTkjS7iw90bK7
	 8BQXOMNkNWtxSVh+6N+BaNe/y4eowPXvoYQgu8ni5Uw/ySEKp+da/0naGBbikeh9+PeEr
	 rsD247LCzDrH8k9R9cCj+xgHtcoVUjDnWflHvC/wQK+qshJ2GS5sJGzY9oJ6dWkqWGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A7231F01566;
	Thu, 17 Dec 2026 14:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516020;
	bh=H1ZUrF9IVdbVgbblpTigipjrMKcx97HCORQiQhhS6as=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=HYctJNQR/VlbeXYqnLm+kyFlz0f5sJ9O3T8v3f88OybS8BFwvgDolchG7mAos02lz
	 9eRo1CwzqNUNBcn1Dhk+NfQyLExkcmlAba/L1fGoP37s3zJz6X0bvdXS215Fe5RAsl
	 f4W6GRpDuX40HvB+PRxeBiudpidKjHygQ566EhkgbfybVTLfUMWEjyANQOxSHC1meZ
	 llF6yx2RPPL0qLdkBCTbCxJLCqk1z88J+WftTSpO+k/HQcslAx3y0xpulRWQIyKeOT
	 Svshw97hPJ4L5Tm4mGGAQNn2M1PlWaIPKM4SCzadPwpG4TeHLdS0HH4CAgoUR2AVQ9
	 wAYOh5EOtx02w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2D1B54D03;
	Thu, 17 Dec 2026 14:00:19 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: perex@perex.cz, tiwai@suse.com, lgirdwood@gmail.com, broonie@kernel.org
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org
Subject: [PATCH v2 2/3] ASoC: mediatek: mtk-btcvsd: drop misleading
 SNDRV_PCM_INFO_MMAP
Date: Thu, 17 Dec 2026 14:00:19 +0000
Message-Id: <20261217140017.38344-3-iasnezhkov@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516017; l=1805;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=JaiVOrz9bbAp62aG+lyhgaFF4AD0WeO5OBUGYF/WvJo=;
 b=byacssa++tNqFW9yeq1O/JViMUI+gkOjeKDxKQfBdBUaFVv4t6iX/j5SubW4aqf1PsBMEEWht
 jIi0rszaANuBX+gqbVQJZdIOhbuaS7VLgkfF4eY+wu70ZMu3QQq59Vr
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

mtk-btcvsd transfers encoded CVSD/mSBC packets exclusively through .copy
into its internal SRAM-fed buffers and never allocates a PCM DMA buffer
(runtime->dma_area remains NULL and neither .mmap nor .page is
implemented).

Advertising SNDRV_PCM_INFO_MMAP together with assigning
runtime->dma_bytes in mtk_pcm_btcvsd_hw_params() allows mmap() to pass
snd_pcm_mmap_data() validation and then trigger
WARN_ON_ONCE(!runtime->dma_area) and SIGBUS on first page fault.

Drop SNDRV_PCM_INFO_MMAP from mtk_btcvsd_hardware and remove the unused
runtime->dma_bytes assignment in mtk_pcm_btcvsd_hw_params().

Fixes: 4bd8597dc36c ("ASoC: mediatek: add btcvsd driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Found and drafted with an AI coding assistant while bringing up MT6789.

 sound/soc/mediatek/common/mtk-btcvsd.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/common/mtk-btcvsd.c
index 19329dd..f0f1a6e 100644
--- a/sound/soc/mediatek/common/mtk-btcvsd.c
+++ b/sound/soc/mediatek/common/mtk-btcvsd.c
@@ -850,8 +850,7 @@ static struct mtk_btcvsd_snd_stream *get_bt_stream
 
 /* pcm ops */
 static const struct snd_pcm_hardware mtk_btcvsd_hardware = {
-	.info = (SNDRV_PCM_INFO_MMAP | SNDRV_PCM_INFO_INTERLEAVED |
-		 SNDRV_PCM_INFO_RESUME),
+	.info = (SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_RESUME),
 	.formats = SNDRV_PCM_FMTBIT_S16_LE,
 	.buffer_bytes_max = 24 * 1024,
 	.period_bytes_max = 24 * 1024,
@@ -909,7 +908,6 @@ static int mtk_pcm_btcvsd_hw_params(struct snd_soc_component *component,
 		return -EINVAL;
 	}
 
-	substream->runtime->dma_bytes = params_buffer_bytes(hw_params);
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)




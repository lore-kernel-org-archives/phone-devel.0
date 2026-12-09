Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854067;
	b=nvyZgfaDFpTiHTimeU75nSXGi19/Bor1vltKUvOJWlz8oU0FkmMhZ/Jh84SMtfeDybsM
	 1Y395Yt71S1R6qsTtulrXpAxeX4ThoNfeD2KTg2kZrQupmzOfmHvaQwS9NgsWt30jRBTE
	 RtDySo8PJa183Ikla40Toc+H9cYJLgXIRkPy+OJIrNiFM2CZtoOes8tOgjhnrsmtHsV5c
	 NqdfhtHkUSuK/YbnT3TUH3skElpO+n273QyY0KG4HlvUDAf2GfMO5g+PqEXOdGkCYJER3
	 xwfq9sXar71/SBf9ebLoquQUkaRNlSBorH4gWg51g0ewASJjEqsk/P1J/nrAmUGbgww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
	b=Q9CW5/AmJHOtoURrtBY+J7Sa8cAPV55xGb8Fiu9wd6BhVTUJuHSsyigdznYZ8LnDR7nL
	 q8SPAO/+fsHysjz/pxCn1/VeyUhaSu1X2QU6Yiv4TtAlGzv15SteoSsflq15KUgIsC3t6
	 E99eBCWHrLfVz8nHnfxZ7n7TxWKst7sG61SW/sOv3EzTYi6/jSeqQf6Ft11rTon3xSKxx
	 yvPJYqSHy7xGm6/+a5ikJhKRyBK5u/VwDWT+zcVpDxpKA3SpajfhfFAm4PZcGp4E9z83g
	 by4aGdukrzYnKO9aV8obw6F9sRIc0rI2P99jacj0H1IJolPGcm4u19U2QuuFQmNBTVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF36rYME;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DAC606A330
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 22:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79DAC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF36rYME
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55ae474103so3368066b.3
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854066; x=1797458866; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
        b=eF36rYMEoO0GeXJyGSA+3RyGEJrW2WdFBZR4xk47/VzUq6BCgTy5grL8Ipp0+4IbDM
         QVlAFGtivSB26aRlTTVNEC64dfg+TSvd0BeDLFui+E3wVKZ3PR4i4Ty+DHRh5iUq/MAv
         ZAKJQNFitAPwNQD8T7YLtPZDeq2m3huOG5z1Xkha95zMRxG2Y0iVDNl/ladTk3Z8vGfZ
         lWqn9qbNCb71tP1NaSJzX7VBC7HL+36lq51+7TJDl0pO472YV6EZatVa3Kl0BAX7eXKN
         2CVS6R7w+LiwZnLnxObzOh77Hm8xWCY5Mp0XPzpT4j/bs/jP4eH0UIBvF9U9wJuPAXhX
         lkzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854066; x=1797458866;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
        b=H/c07OgcXh/b6be5FK/n38cyN/DewC/EWIUiJqt2ILIGJuKM7wDhh9KqKqG54JZraF
         JIMKfnFp7CBR1glH75dQq7OQwyoc8mxA7pekt02ki0g1JJamcZDnvEI2S8SKfomyGZhH
         Rgtjdq+rt2+GbvZ2Fe0eELzziJhkRTrUSTidOL8MKQIzYLd8PgQHFe1CVbZy8Vo3qOnr
         /pQuSj5h1855J17vwqFreHZ7UrblsVJFP82vovNwFPj//EujMDX49sifhkb2bjtSeLSF
         sJPohrFoF8Z2/yGDMQ35pfx8/8NROtpjFsfKuSDLfIQ2WgSC48PAEj8GxfV4/b6NlBxv
         wD8Q==
X-Forwarded-Encrypted: i=1; AL+hErFpJoOoK+/WADywcyeRxRuwVnTG3CY7oHCoYj2j+Y8l+HsH/NQf1YnVBC49T78HiAA42AuTqBsCR7pbDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFV0bfXEIGeCV/FZuv26QZatQntAykfu9cfNLfy1D+B53YjI/Lc
	dJaS+CLBzrXgLwltMZx4ajdV36n6h2fj5TVsnjYivMJAMlXfnnKMuxR3
X-Gm-Gg: AZFdTZcrp8TBa5v+3PEN7WvIovQqfbAknGtplF4YKv3TbjbrzOO8T3kwZEggUyLqRxm
	aQZXYMZ/JR9IdxGgNSyLBoHJ4ox6dIW9SewEbmL2j0Veydcp1KaLgZ9Z2UjmyXGHQN83Xtq+NXl
	Z6I+c3P9xEPHWQqIF32vNt3i33F5xa1Xda1E1LGMC0F8+khmDacSBggrw+Gz8PaYIEbbe5qCkhz
	NzYSxBKvZOkpzx4FAIUldoLzjy5vE4BYbUPWltQ05Yw6nSaVqMItj7W2g+elHPOq7U816lYjAlT
	6isxU8nz0sksYnWjCZs69IYQ6PkwqSW0mfiG6WFxX93FGv9HacHemue3SzWwwxIGNFP4vQ2DJ1o
	RucocEGvmEdo12U77HMJ5zpJsCPAwXfxV4wEiwUvmSC9bhRcp3xcyA4q+MtUMBWxe/b4yARbDEw
	MJF4XJcFEFMCD2aRAd3w57Dur4umNFW0XWey9gvkh/yYgERnzoUAFJWEtqNEbRy91FxAlsOvxZc
	7qSk1OVclj4ywv6M9Lb8FrImlUA/0OKa5rvlanr6tQmSfa5KdAE7v5KtXjYr7Ote5GHqr0MDRpc
	NAanoPpbZim6ACQZfPb9uT7RIHLUpP7bnpGVtrdTDSs=
X-Received: by 2002:a17:906:55d1:b0:c55:8c17:3781 with SMTP id a640c23a62f3a-c5595a976d3mr248543666b.2.1796854065774;
        Wed, 09 Dec 2026 14:07:45 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:45 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:37 +0200
Subject: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

Mark SC7180 as non-secure so user can run arbitrary programs in
non-secure contexts on it.

Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index edb5575976c6..81aa0edf9dd2 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -4026,6 +4026,7 @@ fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "adsp";
+					qcom,non-secure-domain;
 					#address-cells = <1>;
 					#size-cells = <0>;
 

-- 
2.56.1


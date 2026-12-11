Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007696;
	b=u/Z03BwEAtXFU9Wp7omvpPQe6+mhzXXo9ULHzX3h2hKQiitvl0+TlMCza8ATuAYJxJQ4
	 oZlRaiE7xXxgv+RJl9/d6SH8gaMRWELxTfnp0uDAJg8lZjdzWkv2R09kK8kQ6N7zF5RNX
	 KF8F/GTfqXB3Ri8VTXLMTWAsQHnNhwdrznU09DGmeVcagWJt/hjeg1aDvOv5Gk80KtxSw
	 sQbg/ysh7OheiNDek/l+mAPkO5pURsH7+HCZzPPOli7lvumo977B3CG9z56XW6vatIS4W
	 gl23ra+rIGPTaV5ch4uf7wE/rLvMG0OFyeDiW0U6Dddy5azQkxObOun5wdz31qlu+lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
	b=f9EfJwkU3gHgPu4NAVxMlREqSS7dabTBpfj0YrYKTp7vvNosZoiXSLJLcLYvBuwUzNgH
	 iG+mDL9M+wplYE2jenU2Z3HoizPX38oAfgk2aTd7hljnDzMBZsB4uHoNW7QyQXTQWrE/r
	 kmi8pfGCNFOlLTmwRktZdpiX7EIYEsW+bgWK+R6mqjgl4zIlo7o9pzUTuuQO3lqH6gEGy
	 H6u+uP/e9Nfq16memZX3CthV8u+6OVTAuklmv6bbQ9uMbJ+iqTyNTaCvLMlI62xVyOKTC
	 1kv4d3d18MqKZ+6XXuK1THPfvFb9TmdxMPsQXFWKc+zBtMBSPQbeLtSXKYZpaGv1zqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSSz1ESZ;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC1D606A681
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 16:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC1D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSSz1ESZ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so1827692a12.2
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 08:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007694; x=1797612494; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
        b=JSSz1ESZgbopAHCZRWKL93KY65urSDgkOrjzhXjWV70erpfL8BC7SP4qyBdiYHjcfi
         2IjGMv6KH/7a89ggwMLO7EVbcm2Whoc3G2aNbQ6O8hlio2n1RsX8VDk6ehnr9VdI+Rxp
         qmzCXIFwGck+cz4AMjVTc4Znx9Gl3FlXhimy2izvWYVA6Llkf76Q8lif2uaxi+LeNCi7
         7fVuHivCUJbfRJv18sueWJN+tv/Oqb63S9FfZIwO4lpzHRayMkhIO7Vp0opIykfaYQX/
         Cbwe6w3soDSAm+v8q4U1YzL/uhCsnmqPdRDnJSxS9rDh4G0ncmVzFF3DRnCdMqMPOH5W
         ie0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007694; x=1797612494;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
        b=HkPHFfztP8BH2cLBCWewIXgMUSleuZ0htoVNLcyPkVTqiT7j6Sdv/PL/Sr9vNiugDy
         O0gJ7g2fuTh7tdmwWmD+5cA87OWZlz7DqiJL3xhjiLAZXj8w092CfdGwhW3TGO5q5HMc
         ngo/c/P4Ft7NiIzkTjkYRBeTNWj8SlSiyp0YFvjXcilnsBNRYaxvchrUiEz3pTtoTWv1
         SAxTHeOTC+WZFfmC/wPKxCxn74X4s/c6cezhH9v9CSoMEub9artv4rtKxJKmarJJxL4V
         SPf1joVDHaKxMdpqpSYEMTq0zse5RbRcEHLs0Wb4bevD3MkJpqvaY95CiUPVWHWjmjAR
         egrQ==
X-Forwarded-Encrypted: i=1; AL+hErH3n3mkqDowK9OBHg0ye8Rn99IKqahr/nCj5iw7A9Hp6akkyO+73sxMhIlNbSEBMhBthn6LocNliwd/qw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHuWixbTHWnrmcksfKajelspbBBf4TO7SqT8f5pZUzOTZgmrrc
	fDk7S+ng4oBCX1vgQT3f8wk7FUGgjPRVhh+P3hgWXQ7e6HUtd1/JN0uD
X-Gm-Gg: AZFdTZfBkY+ftNACMjzmlZ7aAHf6G2kTxlPK9HpF0nr4d5MvCPeOPxIR2+n5n/Ny/gX
	WAZWYiN7+rEAIjFsne5w1J2XvVaMuD+o5Hw94w1VEAC28ButtoP16Mj54ugHg176rxbBgyOlTse
	egdymVsDh9uGr19TraJGM3eFPy3etz9fsAn8Ed8m1yJOdSa2U/5VkYEFENii+Hyb/S2UDWLju2Z
	bUSAGY1LoAyEedZZsATCSWpUPXETIS+yZ2Hdn2HKn1wy90u3aC9XEfda6KJwlSPzCG4YlF5fL4E
	BKTIXbv3ipi3I/FF/BqgxpIvfan1QuH5ERlSijCiTpDptFgidbT1NSIiNRpPoetJF+lPV9JfjRi
	dRgnMxMW9nk2Jv/TrdQApMWY44SXvgjrZv363s/FBrPCx3q77hDGf8Cj0Us3z76NiDjmT2mECBn
	ejZD1J7dr8RNlUajYBoy9+LwrXmEpEy0jb71xldQGYuXtGjBxWVPPn+Pm/lN+dcvWbHMsCGi28a
	+YBnea4yV2Klu9i5t+KylxkPTvaKH7ItinfjBUNg9eJSXRIVRSL6C+UGHbeg56cQzM4ecRDdu4x
	tdx4ihmuJ0CievQH0Kc2LslrYoKnfxCdDLAAmltzHYZXY4k6aiVAxQDyGuG7A/p9
X-Received: by 2002:a05:6402:2808:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6c168d61654mr2325922a12.5.1797007694550;
        Fri, 11 Dec 2026 08:48:14 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:13 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:00 +0200
Subject: [PATCH v4 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-3-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Add CDSP protection domain for SC7180.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 9e2e7c8cf943..bd050b02afa9 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -486,6 +486,7 @@ static const struct qcom_pdm_domain_data *sc7180_domains[] = {
 	&adsp_audio_pd,
 	&adsp_root_pd_pdr,
 	&adsp_sensor_pd,
+	&cdsp_root_pd,
 	&mpss_root_pd_gps_pdr,
 	&mpss_wlan_pd,
 	NULL,

-- 
2.56.1


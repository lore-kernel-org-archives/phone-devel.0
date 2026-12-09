Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854068;
	b=B2IDADuli4cHdC2gzBuzw+0NxHPMByvdD+VOnJbvIp616bgpETEld1ZTKldQkb3mLdyj
	 /HGTgNCMZ65SD+PhWGeJvVpdm4kaYk4dxOKpIxQSKxk/iXYRkQ4e0M9bD3DiUxj/FNazM
	 S0kc65pxromPr4nH07DwpPwxOwaoTWSz4ibORFkkditJrZAP6HApYYOYo7sTxH5UqLKNi
	 +toDTwhEikNDVxkHrUZlAuT+xwySXgc7JhCFwn+oixYCD9x8D/1gIfwqcLU9aGmLNOTsZ
	 MAH/VPfwN+KtYE4DbPwBo2dpPBk5BQvN5FkZ6FkR2UBIypInuzw0ogBbAzu4CGEBwzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
	b=S4WGu351TCiUsSKT5Dj1fWNz6VPkTO3fEnX47r0yTlHHSPaFWk69+tdpiD4qUYSkWUGM
	 k33rE+I83utZaQ3lP+IThy4xfmX6YErKI2mA+JqpFMWnEKHvQuT2BSGudU7AJFLxtJPjb
	 6vVoVmsoQ4h8S03VSv0w1WfU8bhtq8S/TgMvEfEcRqoU6bcy5q5IJ6SH3HGjrAA2cIYBR
	 jNnFhGdbtjWSVtaHKpAuLCTQJxk62UDGeakhPRElME5ds2J3EBHvVB8F/KrmwI74+CekD
	 ZLbGRrczc83TE5Nu13BvBnF0lZDCsG9zFOx45s3wlIjiJrBRWH5ac/UlBq4/VifCAxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TldNR6ja;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E311606A31D
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 22:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E311606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TldNR6ja
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so168931566b.3
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854067; x=1797458867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
        b=TldNR6jahq+3UYYHClPUxlbuAzs3R0rrWGRQ4oh+IkgI4eV2XWwWX9ozT99eCf5+2q
         HE9/A3NqqwmWS1iTV4znVAFfWPEBdZ3e4xzApgGOPObTHJPpnbJliCoscSkUy4Ux7jUo
         kWGeuvRyXougrbyL5ReSqxpwl3+z16bg8GBKZ6q3Rw+/FkFQ438oUtNeRFlI2adEysKR
         +mSCrjxuhHgEod38BxT1sgBr0sMjG7smfAXbqZoY9Fvx84fFrfWKDLs7qzHHTRNvh2IC
         IV4QHQYWXhUc1PqZUOiwGooK7Ljhp+0Q5sCU5zVRpWKf61KEaoCjN9wHXahGnENVjvD9
         oLPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854067; x=1797458867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
        b=WeZP1nZP9k9xWnmlCFvUn8Q143LkRrNZa2OATxTVgQo6U8GNJ8lMjX275yb02eGiBp
         K9NyGG5ORseJ4ZnS+1J2mJB16c0H5+CFf07m14M1iJnGZ5lMJLXCU4jbVlgnyt58hshO
         mKyX2QcFg8k96VJktYRYqjkzbQjl3IhY4Kryfv2+rcviaTrWzu5zLCSUUd66eQ2NvZ44
         7G99U2SDpNWFq5VAXHBdAmmpMSyi511oeIj8fqn7N6Uk7CCQ+VuBMPZDPFNQh6umQYES
         m+Pe8ixff9o38XNu65Nn1JhBj4hYW6bI/yJTLaf460oWimFaL1OFGInLC/nBlV3IXwjK
         yhRQ==
X-Forwarded-Encrypted: i=1; AL+hErHIW1m7CuON0kB0DIJcmQ5oYcDMYME8kM75TZAiacNrodFCriyQNM2wstnnJuXKOwg7x720VVpm9zQKlw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8bOC6IOVR3aL5T6D4k7BYZXnmVjVSyaRC1VvoTAjdzyM8mLnNk
	V0aS8QTlfKJtwgVCzWIgQF1H95NA8lTKHABlrFmMVO8gRdcICJADNqu7
X-Gm-Gg: AZFdTZfRFrYd+WbxmbjdVbQEZUklvO0wYt5qRULr3MzDnK+2sNDVpmBFJMF7hWrj42a
	4YLmsbI64QeLxXl0QTNcfcd7/uMQn45PiP9DSjYDcRl4Z3LZ/9ne4shKoA7T0zkYcEW3obT5s2y
	j7/nH2OZuJC0iZ6VbWvMm1FeiJtx4SUA5z7z7sc4ZzCwDmCFIsgYue5QnOUNptQ2HpI3AmZpbXR
	Ugv8sjal91KiprElgy4VAFxwpclNJWJLelK0aXXLF8hmXXI7LQg6XuhNF6inv/aI0RI/kjgVv74
	3/oTYb2tbnaXYA89GfiU3CV1mO+8GMxl+C6B79r/eky5cdOW8ga11T5PLeCHmrt5HJowsfh0vAI
	ah8ckvVW5WKGmBi95z1iI7btO9uyKpPHCEQBKrlqM1JkDsV/uTdU4qnku4vbCbpcwvGwtxWMUeA
	8KXEdUtiF2ieiElWse9AMlURvD4AdDG7iRhawClJ2YVnKYOHQpnnH0kQW2hu6XxY3DcGQ4Ui0XO
	uEArDq2IL8YSLyyr8DowfkRz++IFGOJTfiRawG4hSdqA9f7WGDB3PcFulXO2v0rE+uELnsXNRaQ
	6/iyPKnVLjTb9T/QBPaxHFbcFd8TGds/Ttr1cQj4XvWv
X-Received: by 2002:a17:906:5415:b0:c46:8063:220c with SMTP id a640c23a62f3a-c5596065f01mr242216566b.11.1796854067027;
        Wed, 09 Dec 2026 14:07:47 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:46 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:38 +0200
Subject: [PATCH v3 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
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

Add CDSP protection domain for SC7180.

Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 4294a38ae201..7abf830423dc 100644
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


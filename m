Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007698;
	b=mYXqLtl7s4pJaY9QZeV2ueBknRbF1dfpnabFens863GzDfROsv4rSaNgRbCmRqiioyCo
	 eyPBtYuGUQnGjj0qR+FpnqHRMwK0sIPxiXMh+BBh4NJyurq9vwq9PUl8pxDhSRAvw1FrH
	 AsEH9/ezIQkSScly1NqhoZSsfJASe1Tedsw0dLubUaPHxQq3X5euvs8NEXirQ68qgRhiF
	 7+uVIRBJ5Vx3wjL9w+wIr1sMZtzno9baA3DsJiW78AAtjXp7+a8geiMYlHTt6cUqWbvT8
	 YnUDeUzbDiQwd9Znx6w9NrYAxmizaHqTdcUxQaP3hqbdDG+hglG8XM47n/e+fWGP+jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
	b=psXMGV1oJH0AebgblY4GgBc6tPxMYdBE2oTbTCj+uW8cbbezFTLmQOpbyQy33KjwKyZG
	 ju6pYyfcqBdCby8e3JA5vfsTZ5XODxwy5dtVWBhlrGw6Cn1oVQp7wAUnc+rcRkKg015hx
	 9JtTEjLF1FZEYmQ6dm85MCwZKuYb2NPP8UsyjoGFJ/jHNdXz+U1FC2j3AU1YM0jxLoB9D
	 EecfmyXrM1eWwzanOCyDQZfF9BtQL0FZ5q6Ieyt8UVmVHh0t7NTDDEh3q6kyyNXoGrwB7
	 784hneu+4lC8Xzi0tKdqqvcBqjN2yMeJefPDGeU0WFZ+ScDBkkPCQpiMESt2Hj2lNMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHk7qNpP;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7245606A32F
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 16:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7245606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHk7qNpP
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so1439626a12.0
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 08:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007696; x=1797612496; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
        b=AHk7qNpPlpHKAUFDjPUV5tX+DtKY1z5pFgp2QlfGhD76TIrCmpBrlu6sU9K1oCHeMy
         s3OYFohGf+AHgJU4yBXf4/nISIV7Ixqppwtk3RR68apkhf4jE4T5MKsVd8WGcMmXKN3U
         LYfG+5c6wG0c0WdKjJqB8cvvkv8ZFQ9/kD4VsejKg0CjHz17dQiY9QZSIiNvoprJ9MVD
         Ce+Z5Bdy8hPEFSTDaAT8Ru0JlzvtjR7DG0kZyAzyVQki0bTJY8ePk4mLLOVedGAiegl4
         i2tQt4h6M2tdPMBC4sYhIetp/Z69VancGC95zdgQkRj7oO28xMNbu/Azt89EpLCmeHhw
         oeMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007696; x=1797612496;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
        b=zq7dd+MUEdf9riwTCEigZqukAMi4Hwji2Ai/yYbtbPcY3FhZmT7FKmlUfV2XSbH8Qb
         BSRNdULnrIasxrW9hze7PaTXxdHmRmfomkGjDbK1geRtKswMCEXgBbRujsjCDNzkJCyh
         3W45q2VKMhfTKnS7q4NInDAs4hkp+kaanAY7ig4i+RqO2LTPN/GtrjGU8y9zRDfuZmWH
         nKEKK+d5Ympib15W3vs7iAyqbQ7e2WWQsbHUEp2o8U6PKPRos8hkDUYOOniSZ9JhLK43
         c0ZSfRtpnbXkBE6/N2HKxR0LsAblGCygeZGewCqIOeScDKK3NDdwlHPV3zwkdyCfV8lC
         nbtA==
X-Forwarded-Encrypted: i=1; AL+hErHCqsKMupMvKJ7DL0L1Opgg5J0zpqofxVmMiEpDG/QbiNEfW/T7459TEymHdxod0o5+QKnCZaHzfln9+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFn7jHewHA3qC+znYQp0otwgpLduAskbdyd+BYgeL3IvutGEPVh
	ijeaUJQJOXNkun4RINrrgb149dpnza8BUuKOd4V5TaNdoloz+mpQVwuycYEdt4c7
X-Gm-Gg: AZFdTZfikZaF6o0WqX9ZyDUG60OmXuramX7gu+y3MlTarrM49MkYy6/JVZTuzu+d8+p
	iPL3CsdYmDbVqA4OZTWVlcD4OdbnaBwWyBdftXWvV6TtUj1SsYkzTJoYlQcaEBXKBj2UgsC8k+x
	zl75mlNbAFlQiGDoN+5L42PaMJMgvljshWsfTudOMk1QsHfH15EYI4KUe1zIfVMAhfyEzQebTEc
	A37xCAGH8XMqvlbuFgMQJTSLtV7iK4jk5uMLr3aS5DdNTui/NfkOsVxkc9TzXxdPh851Y62MGrd
	MX/7WEfph4eRUraBNXnVtY2wJjKOj9nXhZNqzHA8pk8B3JNYrTNfeaf1ZXRS0ch4NsRKsObLqJ8
	nuRFuUQ65Ack9oFTboKX8H7djs469+jN/9BhbiYWNE0mJ46oy3NH+oNVy+iXYxNnqCT9wyA2J4A
	CRKslG9FeEAFClTJ+CTVge/wcs+oArEaGs1TNuEi62kElZrnkYW6N4m9dqLHs7vvLrQS1r1QGfv
	ZdURh4HYmuwBc86kVHMBv/un/bWkBbcsug1mQZDt/vEB3lKuHSCbpM82nyDls7K6OuF7yw6x3V/
	y6nU1p+lCNPNBZ2+hCrVGLvV5NVa3N5VBuDZkEFddhoW
X-Received: by 2002:a05:6402:1e89:b0:6bb:1300:89fe with SMTP id 4fb4d7f45d1cf-6c2001c0f51mr1436651a12.11.1797007696132;
        Fri, 11 Dec 2026 08:48:16 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:15 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:01 +0200
Subject: [PATCH v4 4/7] soc: qcom: pd-mapper: Add SM7125 support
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-4-6373edc3cf60@gmail.com>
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

SM7125 uses the same protection domains as SC7180. Add it to the list of
supported platforms.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index bd050b02afa9..e76ef3b27b08 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -687,6 +687,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,sm6115", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6125", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6350", .data = sm6350_domains, },
+	{ .compatible = "qcom,sm7125", .data = sc7180_domains, },
 	{ .compatible = "qcom,sm7150", .data = sm7150_domains, },
 	{ .compatible = "qcom,sm7225", .data = sm6350_domains, },
 	{ .compatible = "qcom,sm7325", .data = sc7280_domains, },

-- 
2.56.1


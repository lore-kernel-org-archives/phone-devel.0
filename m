Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854072;
	b=WBbpRgcrDULarIv/zdw7CgtWISVatFR9EHfBiyQpeR255oO8Lm1szKyFYzxxiOSsPeQo
	 L+ymhpmsPj0XMtA4e3m3Rw5XIhL2yUtX1SvhLIQirUmVMFbW3jXHjscorcUd25rHFgvat
	 9ugje/rnW7KCQCe+c2tD0uufcZZlmAssW2J5Z+KzVK67+GUuas1F35G7Z0kZ2IVyCUhHT
	 uIJTuDDkmXBsXm15rxhpcbFHQk2aLbUFE/4TxoJ/3lQa5X2z1vRNIxv2eMC6WKhHpHpzD
	 tgyWMAK+SeTWdy36un3GPwtnzgqgyQqGVM0W3kCFt4lJpN3RGm0dAp0la+5xNgfFC5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
	b=HH0AxjPMuPOPmQT8J1AK3c99VG7WAPWoNSvKl9PSrfkia27SQidZXX07lIxpPk9TZqrB
	 wq8GUq2k/q4yjFQYY0OtxyNzibPnQPLPF73sFi+Ovmo5CTlE2WYM0gb1O908Ls3TIZeAu
	 O1wgihRxtOyx2KspMor+PxI6thHaQaLGVmncoLDXI/ag1zcuPMtG9IUs05UxcQcdojy2G
	 WhNvjlMR6XvL4qyh1OxDG9o2vnhdn44AQrn+uQLDy4Xite9pD4R3l02jG91ft1Fma+ybP
	 o6GsGZAve5tFVi5zMfwM/sqAu1VEpCR1BNG03pyh2kAdImQv6VlLFp4Ews9FOPFD5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OH0/pTqV";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EBC606A338
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 22:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09EBC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OH0/pTqV
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55435ba668so226754666b.0
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854070; x=1797458870; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
        b=OH0/pTqV9vLq23GRHvQoS/kBauwiGtaXWVDlJ735CqmVF+TLlatGYOk5sPvzgFRm3N
         udBJT5FRJ/I9YsNaEtD9SBFbEoIM3sr7W5lQ8KMSk/0r/LRQlDyLmsH+xhCivSxcf3oX
         RIK9sKggdDRGQRYef9NG2axfTwhleLBu4t6BDtbHG/AZGgrqXfVldwBBkdwjMbE35dun
         Ak78UGoR8zHgioFFZk1RY1nnzY6ewABlBeFLnMPiiSS4seYosn/Mww5GutHW0B2TZrcP
         F6H+kpzdBmT05VbrzSXsCHZjP28/QwjbNquZqPJ2fWpuHrVjiK1Df3X1O3hRh6hgy5pu
         IirA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854070; x=1797458870;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
        b=fZnmalu9BwE/caxpFcCq1S4SQvObJWCbaqJKx20+zq2yLTcd5nDoErkB+Ck+uoM2qQ
         7qzmMi9QYDGOqGf1Gjcvk8vbCxxAqoTuqIfO4RZR5b3SyoMjxN8pG4nms3wW4ITB4pVf
         R9BtWfsv/0myKCU7J9pZOeldPHlXCx11qgjgVDDZfw5bMk2ldyo1U/teYEf8jbsGjEdW
         go9UL2MOEhnpMcGLN5DKFcvGbzRYM2IZS8BGO8Ic54taVFXBnE5myUI4EFfAh15MbJEJ
         BLer6P4fkrS3lsFIJ5eNvw0RZLYNdbuh0IYI4oKeDzQkTSilaJo4WYaip7a5W8ZJs5mz
         dPEQ==
X-Forwarded-Encrypted: i=1; AL+hErFuEOQ2TisarLQC+3U71lTjnYJxPKP1fW3io2JAQRkD7MnuSpXMOZtvlGMWfeJxLYm+ekoZp18zJkMpQA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFvb4iThCMDJI8JMDaGHzvDIDYUeQfslHIqCzXBEg9BpjGDqult
	YhH5OmZZA9pt/3uDjFJ7PWLdDemm4YXL7CaaYpV3mUYE668MB4yu4yoS
X-Gm-Gg: AZFdTZd5CLxsSsKR0Hnd9gBRGywMhczf/3B0N4Gpn6XrxCKXn7D+DuxxZDLUvWul7pp
	aDzXB7B5LOGPbwwV7g3SIWysqaq9w2tCgD9txINoA7iGj9qjtBB0/gPZma4SQ5/HsS9L4ANN6XX
	2qsOaRV0Xk7LpvcwZom/gwb9utz6wIa8QSxzwuYfeJhiEfSpeHlA4SJlNV6ZzVnUYVaX6ZD+7lQ
	tZ6VwE0nNdydPX2P2+Oa/Mdj4iPmYdzEroI7oAi8CFOQ4Vhfv9X5e8V8rTS4olZz+SrJ6apetRP
	cnYXxTUos24rRv0widUKFPmW05YOpvlc3vsdmllw5MN5QLLMpXe8z6VOqmSm9EnrYDb3kDR1UBt
	uo6o/+xXSPyAYICXWV6F+BfaUpJtW0oVkz5JF9TRYsicljNWLOFzHBgKl7j7fODksRgMbFJWGUG
	MYAeKtZgrCSAXQk8jBPo6XoLtc4tDb/Z/g4oG2MF6/tRmJaF0O38AqbNnA11jvBMzaf2TqtPc1S
	ELjFMDGkv5kWgAwXR9jmHyp1IdKe+AP3cjEaaMPFfjt6lTxAFKGimOjYjkANt06dCc5WMARvSLN
	halAwZ83aDW+pvIsMg17ubECvtct+f8iiixDFHcMwexwE32pVJeqnF0Cswj406HB
X-Received: by 2002:a17:907:d504:b0:c46:ca2b:84bd with SMTP id a640c23a62f3a-c55965bfa8fmr294550566b.30.1796854070364;
        Wed, 09 Dec 2026 14:07:50 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:50 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:40 +0200
Subject: [PATCH v3 5/7] dt-bindings: remoteproc: document SC7180 CDSP PAS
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-5-1362e367ffa3@gmail.com>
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
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Document the SC7180 CDSP Peripheral Authentication Service which is
fully compatible with the one found in SM6350.

Along with that, allow the compatibles to only contain SM6350 CDSP (or
ADSP) PAS so SC7180 CDSP can be matched by max items rule for interrupts
as well.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 .../bindings/remoteproc/qcom,sm6350-pas.yaml          | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
index 42e02c64347a..63d55274006b 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
@@ -15,10 +15,14 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,sm6350-adsp-pas
-      - qcom,sm6350-cdsp-pas
-      - qcom,sm6350-mpss-pas
+    oneOf:
+      - enum:
+          - qcom,sm6350-adsp-pas
+          - qcom,sm6350-cdsp-pas
+          - qcom,sm6350-mpss-pas
+      - items:
+          - const: qcom,sc7180-cdsp-pas
+          - const: qcom,sm6350-cdsp-pas
 
   reg:
     maxItems: 1
@@ -83,9 +87,10 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sm6350-adsp-pas
-            - qcom,sm6350-cdsp-pas
+          contains:
+            enum:
+              - qcom,sm6350-adsp-pas
+              - qcom,sm6350-cdsp-pas
     then:
       properties:
         interrupts:

-- 
2.56.1


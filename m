Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007699;
	b=ErHIty4STyMKJibdhWVGDS0qMNTLnWUmNjR6SIpIaH/yJuUuCG0Ax0H8Rx5gW+1FjLTS
	 H2x88oSSBOa6oLsWTpA+6D1qkBGsbyf/wYeoyYEaEoQc71XyPtCvn1wr3AGdzW6vbUj8B
	 wtHg+6gjvsIIF+uoZp2tvAGxcZZZubYc2iaZ89jLsNON8Lh403V/WaMhNYyZyOjmTq4bj
	 h2hF04B2QFu4myFX3hfmrfq/MtCrVySUYRiy6Q8QEZCD2MpaMEXukRqikYHY5UJsr9Gh5
	 A+rn4Q6Mgiw2PRP3RCPc8v2V+3k1ToD3Pg9+y9bfhmXf3K3bEOv2wQWpE2o8WMWXy+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
	b=wj6eZ+Go/WXsD0bwE1OCGj4gU9oxlMUrrFcO7U4h8+eoGeGyqJiyu+mUextomoN57p5b
	 2QN/ZFTLW+ap9qjtCkA9d0Sr2aNnSogY8jc1pZnVtTpO/fiyC2cM6yi1pn0nyF8dFX3wv
	 2uwmZ/++0Zoxx9iuKmRA2BguzuFpjm49OI5p24Iz/ahvxb2U/5rLC1ewCRRaDnrj8PefK
	 arZ9UB5tkXavVhgo8jpVstzdDQXCRcJqdWXEzW4Ebhj4sy7DJ5BjYOE57VBMHOnzBb1Rm
	 3zLc7AYvKThlCXEijJXQDegdBycIDcAIZb24UGBpOpEKhL/Iw6p3QMThvLC7pqiQYcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAYpOvTq;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141E6606A330
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 16:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 141E6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAYpOvTq
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso528745a12.1
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 08:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007697; x=1797612497; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
        b=KAYpOvTqCt/fNCLniH+hlYvRMg3W8b3dCXIqBRl74S3YuO6J94jftQ2gBmMlNajnC4
         CS0l0u0/gkkkoEzDaLzaJMDwtx0bsEc/zN5Gbot5apOm7B/oQ5BVW7bbWTjkLCSuIEra
         eZAjVBTxSD2ijVFK6Al/J7kA1GO23rtsATwpvCSrsf9HCrtM5zc+E67rtO038AAb9eYr
         opglfrmMoSZupBRPzgT9gXbQgGE7CCoVOE7shpZMqJBWV0VB8NWAKwSHMoriMcJN0Cb+
         v+JjHiXcBkMOvDzBLCmeP11tP/ZvWO+8a15yqU7BKt0DIKDlaIKKoMhRp/hhBCxyNf3K
         xsoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007697; x=1797612497;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
        b=y5xSj0j/5RPQV0P7Jj54hDdxa6mN4Obea+d6kOhO1EAp8THFTkVtAj7B0YhFE2v851
         UnGGKHL6B/58N8kA5ilCh2EUBXjNmmRLuEY6PtSjUgQtFVNCc2QHBMa4MmtmqL9xHA/g
         4Ac9H3nVFaXkkgwp+ccZLTgHqLS+3yj5YXJODG7bo7ABdW/rL1MoSvmU+7/0Ut3QPXNf
         djMdSJwh9ajqYrCAFkGmuE7CegEkPGiMkeKUkXsz3ltt96KoYmpg+ye4On0VeuWW1tYc
         5KGjkvvgjywD2u5DWR9SeGhAvo+fhc9UFtCvAZZPzCMtfAvQ4Jphj9SHbfblXQ6qUkaY
         nTkw==
X-Forwarded-Encrypted: i=1; AL+hErEzDZHF54jqZe4UUJVMIxeWtA6AooIJy0WOEAIxXAgfTdivN2vBFwOGMu2VhrkuiSJyvi1gLkx0MF5HKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEbTd0v6qGJyMpV0ysPrTykrmrgCLCVX5Td2xbDuYdqfOimqsYx
	+SwIsU3JXaN28srD9eOpHnLi3AGai7iWKeX0siFT9EoJu+OxovKASZvL
X-Gm-Gg: AZFdTZfDJEyGb4/YP07VeyYKetEUgRdETtNBQT571Vu2c+mQhrjSeVfWjm0NMEjgUMs
	jrB/bR+QSBez6eTPmUkjKO0m76ENQcuRHmFvgK3yus55UHI9cCxZPXdoQ0b+Uu6aSsy8C9If6YL
	2hWr8Hq2xB/hman0nOfOZxBO3j3+1xIJmHaG/Fm5wFFo42Czf69WMPd3frJPOBgyCH5rF0wFbg+
	2w6GfV8toySsYYO2OA+riSRC8JT88MB5p9yMgmTkY/MGtDTZviHjpTt33WU8QzrU8GrTDzqArAc
	t8ybGsmj5+BBZBJGlDwO94T2jbgdG3LJLl5HfuVuYEguYFn5cFJOHRezZcubBrbAkq1bVUVrDxp
	3MX/vAUdhjbDP0j3QjAO6olXyFcAinKtYGJdqItqiFn5NXxaY/kyF8MbL3XjCPjwPqvulPgUHCY
	W6BgIqmdOCSkoXCQd0YvUoVhCgdisgDMvvyvDR2KI4fQLSQ3L/tE2iqqiltRBk6bl0/TQt+mCkG
	88f8z4oGAwkRGOnOGE6Y/nf3LJ/c1OtZCw0VkPa5R6sqC37bar3B4GuZCzgnSCKCZEToJZEHzLc
	uTSJ62iz5jdYidParZhJYg5UB6d+TG5SiOvxwNS02TU=
X-Received: by 2002:a05:6402:a6ce:10b0:6bd:8508:1ce8 with SMTP id 4fb4d7f45d1cf-6c20088fc22mr1087329a12.14.1797007697581;
        Fri, 11 Dec 2026 08:48:17 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:17 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:02 +0200
Subject: [PATCH v4 5/7] dt-bindings: remoteproc: document SC7180 CDSP PAS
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-5-6373edc3cf60@gmail.com>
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
 linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Document the SC7180 CDSP Peripheral Authentication Service which is
fully compatible with the one found in SM6350.

Along with that, allow the compatibles to only contain SM6350 CDSP (or
ADSP) PAS so SC7180 CDSP can be matched by max items rule for interrupts
and power domains as well.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 .../bindings/remoteproc/qcom,sm6350-pas.yaml       | 24 ++++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
index 42e02c64347a..076906d5027c 100644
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
@@ -118,8 +123,9 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sm6350-cdsp-pas
+          contains:
+            enum:
+              - qcom,sm6350-cdsp-pas
     then:
       properties:
         power-domains:

-- 
2.56.1


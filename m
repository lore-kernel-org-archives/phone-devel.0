Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611994;
	b=ei8r7AKoz3J0rrLBTNb3V9SK94nO4FI94NcUj/rKZ4NSV/GUIiHDub3TdUYDHQmN4B94
	 hA9nkaSVgxxooh5K+jM/TKun61zCtTnA8Q5j3AtcyZB/UODju6Eo68IOXClUY3q/PSWie
	 /O9+QOyx6KIWhsvXpkhzZIehKO6xD5mqLPEc6dG0VJYjZvi75HIF9+YG4QEVP8ne1aWaE
	 4lJNw9MRggdr2bMJrJYOBBk9gJ9gE7ZKolW8az8y/bPOqgd2EKuE/KMbwXf01t74j0Rum
	 uSPh7gL+otAgqyD8thVazkB0fvNoVZMMrgtj0KIKO9ddE588xkG/3NrCbrvNjBN/Q7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
	b=Qb5o2sDLrgrCEm2a3GBcdVSZ5jf1RTu1w0G+mhdNqQIJfRj9ipfxxQqd9Q21fhkesRbd
	 31dcRFiV09/lQvXT6lqU5ptrggc4tMIMO6Q/4pshak3ldozuEX9oEgV5K1fssSXZMdI7m
	 KZUpaO/JLhamFn2SHNe8F6Pbl4L/U1cnGNqtivqWp7XVY4IadqvM/lk0aCQVm1ggyWDea
	 lr68+SYfBF3IttKY1MGkNUmrvgHqgU2q+0Un9n1FnGbszFSW924P6dGKon0Ni/jeGwjnN
	 uq2cF5dxqRL6rt/hRUC4JTpbsM1fm/9JS3BgiQPgHa97Vx4SGEAPihds1b7rxgxJVxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Ijdu0LXO;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2F6606A698
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F2F6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Ijdu0LXO
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55abbe80d3so353001966b.3
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611993; x=1798216793; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
        b=Ijdu0LXO7XR8yH7KCS1TBfk0TwKamLCRGKR/Skv15Vk7IlmR9uplNPpoyleXx6IPS1
         kHxDSJ4hGdwqGY3RVftI25R2KEYJEjoe44m2SNe3u4tGd9mXmfyz/rP+PsBmGWqZkQNY
         slW5ZUKTFPHctOB5AbgD78ImznE4cfoxNfB820Ak0OYoo3NrvOl2079/9JlPEPMz7k9O
         A1eMuP/AH/KqDZwaGEQQiJqfXAxOWExsSJ523SOZXNtROyVbTgJXyza4OczL0lEvpiIV
         J1oWS8DbaTuf9C7PBV3m+4Y3qK+5rY9mI0wbENO1YaDs0OdTFbmMuqLEo7j2hhUPvHlH
         OcjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611993; x=1798216793;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
        b=1dDSeaRJ/aX34HbHxvU/ReA2vfzShXVMsswynapExJsunK6vIzmnj3qKPzyTs+3gcE
         jIvkgHLfKGigpSMdntHMN+PTu7mHLTpRWl4oQO/XEmlS8C7TNGNbvSqhZEy0MtqCkJLV
         M0SjjB39bPZV0mh6IqXBrzuObuXul2NH8E5+u1XK1gnhWifUVa6bQukSgoFmHjnfa4J/
         hxpea+ZiunyTvfNTyCdiCtg2+w8X512SzM465JB0l7J5s5RwitP58qDnx0MNAuE8Kgf+
         pRKBQ0Gd99Vwy6ZHg6V1+Gv+SO+56gpmrFthBAN5eD6/Dbt/7n2Bsv2UzE2S3tWp0bTt
         +jfA==
X-Forwarded-Encrypted: i=1; AL+hErG7mmqJ831kkQKwIRF7qPjf/cxK1s5HebaHujv8wwVP/qHuE3xI1RchzQAe8+CvG26daexZkMv451kBzg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCch38l2lN7vPQNPxG33yRQAIaKB6P/KM0IBsXPTMC1g24Jeql
	PMoZTapCZexpDRk+VrylnYiMsGqJkveVTDT0AzjAa5P/to+mg7DWxEEZl3DGamsRL5M=
X-Gm-Gg: AZFdTZfDXVNSoyRx99L2nRzSmnkRFE4E7L2vHVk1FuLo+wtvgHV6MxxN+zIM4xGTxVI
	s2n0zkuFJZACk09JLgK4WqncMNlQ6XVcKMFLNFJMn+lKT91MHeJSB+HWVV5KJGfmU4TIir2yTTt
	ufqoU0e5As4PnC2U5gQb15HyNsSgmtE6nrbP0YjxpnrfyYxV5ZHl5euWsFQDmumndvjUSXhoWtG
	szMKFOuHqeRWTAo3tAGE34EtmiA/JwXgMWhsdKXEVMsfvmOSB/10qHyEHgi2jjr419V6S54Bu7r
	kMgT3WqnhLMlJQQB6/TAXjGZozrYH69ln02HdrrmrjnRJ9fO2rVF+qM3lWLw8epM5+yD5NSsmes
	C+qzYkakdk12QABhwiHQhIwP5rqKMI3g4ziaE7LleY9owFLwoopYlT4q3vbR8R1RgT7z8G4/qLg
	xxEzIiLxBRexTOyhq+aHiYcxwWoedG+rg8abITBWwZrF+dbY9JB1gH0vcdbZJlXjrPZ6nXWH3kv
	Jy7UZMH6mmeLawl4K62LJ8L3oV50ZJAtVxTZcuB90jCtIm2if/Qk04xDzvkHkDHqu4W8yEZp9X0
	tE/SRVOhTrcro8lM/zGqFsqaPYHkwTSYkWysQLCVTPQ/38PMmLCkc1g93HWs7DekvedQZr/9KgY
	2nwmPgG2L9yns9bi4dwMUzHw+xUB4
X-Received: by 2002:a17:907:d0e:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c56a35c6c9cmr466051466b.19.1797611992833;
        Fri, 18 Dec 2026 08:39:52 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:52 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:41 +0100
Subject: [PATCH 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Message-Id: <20261218-px8618-v1-3-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=818;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vpWl4mhs42fKPtatK9tXm5kVYfkMuxd5tbhLivJDom4=;
 b=+aIvMToqHuvBVI9sgMoC9mTqCxvP6pAEg/jQPscbJcOq2k9+c/6I4HCnUSY+9tNSVmoAwR+fP
 WTD6q7BfYmRBL7bq/dTaud4XufXmry+IBGl4M66+bNOu7hX/UfVZvFk
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.56.1


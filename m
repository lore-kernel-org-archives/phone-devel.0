Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949946;
	b=B+XXYxmHlAa0v76P6e2m5FRpDqxnTVEs0zTEDyo7VY0ZstyR8ALBINkogKPZqroKsGzT
	 ejfx9TWA0K0g4Mx82deNubjQUiSyjNgvpJBqVJ0Td4AYG0oIwDXanTGTyzDaM8ZiGPvZB
	 N5sbhO1aXe1XoGJWcjqTSzC9vBYdnAk/4Mhsh52SRqNJAd6ZSuRWv9IqSW6/ex0+oE2xU
	 dB27F9tPW+oYFjfl33tEg9PBXMFTLZNAAZy2MavABKOB/Rej1LVob9purUgvzsdA9WO2t
	 NX2yyjoL2c3iygrGOIjZIPM0sOHSc+mxBQ6QWUyO1eH9KUs/RGt/1rjfjg/DFUF7wXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
	b=KMQKgYHpOJ/JgPpBXgBFuo1tcpdLX3cIqDYGLGRs491cOzOPmg8Abr4ldATw3idTo/TR
	 EG14gZc27BGgmDQlBEL4vrbA2LNk1fNcmsGFvET30/l+pieoBK2HSxbXJvHTRx7r4htvT
	 iLduzdkjmtQMjk8sWsw0WaqalZuQmdsuj1DIQk/aZZ3F1Z5ZnWyumtGKxYysfqZMPTn4O
	 tO5thnrgruCJosAVB5UOWE719iJ1VN43L6FNF6EmkOXy9kiLWWzcMfxnYTQLpVjUvskXJ
	 McfwSvYoOryw7fu5tP27FCw9srDQdDf+G//4mvZ1fX2D4qGdUlYg31U3ZENC9fY8/uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=sYFFz3a9;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD89606A695
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD89606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=sYFFz3a9
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598e3634b5so174956166b.1
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949945; x=1798554745; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
        b=sYFFz3a9DwSg5wafXY8wF+XLRafEJSu+IyLrdfJO/BohKGorNeQh9zgg4emN4o0YA/
         vRNMoiy/FV/6RkMPHdA/cKW0hNRu6VpEPyX+lgEFsG6WvZhZYThwpzdevJaa/9L6HhvX
         sb3M45nuxYHxXEfHM/5jlWjdMmxb3tCdFSOPhmzQC41oAdQJHVR14AN3sSxPNNzLNSny
         0kuX0scKv+XSq5rnEul1hT/A9rfwV2FV0hMj7X7TzYBzqCFSVy0r6HSqiAZ6vM0GNS0v
         h3PeYp6R43Y/cNUpxmJ4ZdfALj1pX7G3aKNzFKXy+TjHQN1We4Jc2jYYjB5GqB50+jID
         JGlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949945; x=1798554745;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
        b=eQPIH3rYNFcbXzvy2AdRA6JCwfAEagv4fyELpTdQRbKI6MdEschrWhWtBya/vqlqOU
         VmxojJl+0SGsJLVmGR3qRtTG3Y0h8b9HMv4SWakK6KLOujFF47y2TiDtQiP1EaZOm1ut
         NdAMxTldhHCY8YmuxUjvme4ZmIp8h8gJM6ExIZT/f/wcD8Gc7+vBX+AVBp7LyWHY0+4Y
         Idbsezkmf8XTrql0jB8ihg5NMOECYyoa7sY7rvdD50QG8Ww1UvkdJ6RiffYeFpubi361
         HLuYP82Ide7UrSABIdXVvZ8fCsyMf1QAHbEa2XMKEHT46OnJEmFSvpEpLRM5YSz9KnYI
         kTbQ==
X-Forwarded-Encrypted: i=1; AL+hErHd6xIY6kgO6b1vCkT3BRI2c9QHpVmnMf1IJ7G+BFCHRrwx/sHsE8efu+OKcj0PNmjghPi5+38e5Txrvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHubWDA7lyynjBJ+qpwj2XWd0XKj0JA6/NtLVFjXYH5ZVVDNfsS
	ZHFqUb0LmQrd0ur6X4qMaJMUFNSDZnswsyml9k8SJfnVdqaGK7iQ/TZL6wVI3S3Ilys=
X-Gm-Gg: AZFdTZc4wWVGRkZIn2Sm+iAYN0pB1Ay3g30h2N9oVH/lT6uAoNcKYciFMwI6pLZxHHO
	G1JMBPQTlbnO2dTkvEv0P9MTJe4mLBJJ3MNPCO2WPvcQalTVd+wvpZNT2KkSeT9YL9un/u+u3jU
	9s4hJkrHQcWWA2tY9w6/GR8T1LJSCn90tkeIe/A/RXuLIoCi8eNzrwnCq3Hc1Og22ncA6hFoBqZ
	lxWeRMyeBOyeNJer4iZnaiuaYW1qfYYqS3G4uuFw7JAdKwZIVQnX9LxDYCqe0HUuE20pvGkqk7m
	+KzVRYClFV5UT9CiJA5okOyIGFM73QDtnYMgv77R2GG6S3o62I6z7XvbWeRLfJcJlCwgpM0/Yvd
	WvejKcw6RlWqRe7xD9tqJzRf5j0ATBBrssVKWIsGjn+VNmb17fqgZo9IXzLBmygJpM/rHyF4OEr
	/EFr5l92+QazQv5K/isHlbXS9sKN6QtoLX7E7W/Y9jzQzz+nuLJ71gsGQzAlLM92RvWh8DZFz+X
	/4cTG6HG9voFb/N7gUkgnNjDvq+t5EVhJAthMrW18+wypdMG0vrPFqjGdKfkmKYSOcpLZ/AEhHc
	Cg1QQdtmWDjTx25AzISIbmDYnaCLKhSzSrbHnRjvgaIwK7EGj+/ACfSbSLklVsSv2wiecTVhVJB
	dE3RmQB5j0G0WWNrew3bIpTzZY/nd
X-Received: by 2002:a17:907:c1e:b0:c59:890d:92cb with SMTP id a640c23a62f3a-c59ea828400mr147042266b.37.1797949944981;
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:18 +0100
Subject: [PATCH v2 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Message-Id: <20261222-px8618-v2-3-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=b9fEIpiwXuSFE2n0kGYPtpm9jQaMza/PX3pICfbtwOw=;
 b=01aT5kZEfdUVelPTV31ShmNr9DQ/ojQndPypawkHawTr+lehJRgYlIaYLqcMI7o2k6TfdbBqN
 hfxDISKQXIBBBsuFW1A+8G64IHaELcx7Fc3KF51EOONpU2zGeVBL2yN
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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


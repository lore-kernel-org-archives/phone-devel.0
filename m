Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612000;
	b=Mg8UVBdBmhAh3k85WOgZaaLss4ihKGonZ14jc2YXJG0ABgRI6XCTShFyAt8CCfU2dPAN
	 uiVMA1jPMAbQKp5sKOUQPjtg+fHXfkbId+UcVCMOQ/SHpYl7JCUUI7rYEFp3pyMlc496K
	 Ikl/vXChC8wqd3LE9Os7wr6JpV1RPBYIMUb4f9PmRgDTYcytwrfoXn6SW0EtOUWUlxZ91
	 Od86YV5woyB4NIFbo4IPFHO8ny6lUHwoqdVEhVgQOwxeHSRvQymMDRUKAokRjQ+KmQWgU
	 g18lt6yUYbhFDI7fbaX7l19sSzpgvV+hKMlZKq1U/DOwxoUqiiOb65fHINkEZvEcHBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
	b=SOOEe/PTXTwFZ8bMGO1pVhidVZUwkkUBwICM1jb98Q3UI6YcMeoEuMnROmYmTW+NTJw7
	 tW4JeZtKbXtQjtILSy2OQxx0kpkFuuROEaotWOK1LIdB6txI3gLZKn2RW/u9qVAFiDyOU
	 2wTWVQOn/OaLpjhn6e19Pyuy2kRXSG2TbryC9SNoyfvM8gzDZmF1gtqPKNgnL+cDjyBBq
	 ianEjQK4LAaEpTU+RCtjzXGZb8tI2sRWOl0uwpcJwbWbMBLcSwTuuQpDiFUUnQA6KVP4L
	 HSxZOWIOwuKfwPQigbGnd8MUVgwzXJ+tNssozWWlCaMsIoAyON3ZoN+T7F3UEKWiHRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ArzpLSCn;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A3D606A332
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A3D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ArzpLSCn
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c559e9bf774so303023666b.2
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611998; x=1798216798; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
        b=ArzpLSCnKPzn6WDN8z2usH3aG/+GjW2XcySC3Onuo0yCxUNM6Nmdyo1NAiVsYToQBH
         FlW1HlgjkLlGCUJrd2m463QdG85kaDnnlIpODZeFo/2pgWoDWoRzTRcoocKzB3KAjV6s
         qt+VFftwbvc6qhosOB2zslvxo970W8zJnh4IuQSIOb3oZOd8yJliWmN5VIKRhXm3Yq0I
         p64v12Y82dNWN/n42m4BfkKBA1hr/S1W6diiyfzVAnMjCJEh3JklZC6m5WxyEPj3WB1K
         9T2XtHptKgrzKtpbw9Z7Wv91R8XpZ5HQXCGrFGcSvtxPEbrdACCYPL2Mo1NkhYCJv14k
         FkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611998; x=1798216798;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
        b=oUdGHvUkVXpzxptjwPb5xN4fdNiFuGznd5CGmzGYPyK3BF7JOZPcpM5oO6YgIcMTGm
         ihbyabaBtDPnbi0kZUBtBnQMRJx+jHAyFd1LNFstkPmdlH9PPN+yDuqisVwnmwZQT6Qp
         o9nwhiOA+Hs2wPMG4LNRuSg9DtzjaHkPGQkhbOVpNOrg5nyMCdZFCrnpuVZU0tawc+4t
         /kDMvEovNoaykEtHryXNlkcY874J3jEqPCZEuDINHYrhaIScOAedjHW73TLC7s5iD/0y
         0EoUFZB5Rg9xg5MKPDPOYUtroESBooA0XsmlDgtnI7j5JWoWZKsRsoA1YxSjCARCuCR4
         buNQ==
X-Forwarded-Encrypted: i=1; AL+hErGf0p8mlTThc44YmVHYZ+NQnp7Y5rj6Bbi9AlzawjQFjtVKBCrpr6ymHkJkd0ICIFB3dNM+j72W0lp9dw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGUFcjJZYvHNxZUwaivN5WvvvnexShcriU0wiF461sWEBIdbBSG
	0VEkXZlrTuuswrvZzR565eHs7yHE/Q8p9OETDb5IG7MJH0ITT4ZyoH855J3Q1cUV/NE=
X-Gm-Gg: AZFdTZdVx/FM3WKN2Rkb6vIdXZBvMl7tzo6gRdOyN3u+jDwrFUeKNmlvzA+dLlpiSWW
	ZCH+McZVo3ypWVJ0JiioAq2Bn4DDmdj23Tk59eqRv2Qx3U5QSAbvfxRWhnGBY9j39IEc2ZFAH4K
	121EJcRg6RihArQCKExmigHf9+liwMoV0ZEUM2OQKmIY04iRZy7VwnE0vVOH07Pb1x3287Py42R
	LnMSlZFOuDLJadvUsxQMqwrpIdjREzxWgMohEBuxvrZcxMYgStsRLhuYjYv3SlHq/4dLKY960A/
	LT/zMTSi9af6xdyomEgmvDJRvgOjNMWWROMwPcpfMufhjIGR1BLNlqDrWWoZHv4PP/C5nGwaldo
	w2geUXZjDG6UIYyLO/IzsCDzwPW6N/jyqY3CMTcpiXgdASssufll5JR7MbWl2U7f+dFKyzZHdSe
	ISp9cADo7s4tZeXth/PhcARMz7jXLICdS96OEdX1jNW85v/3y60djQeNOoWokXG5KAWGBQim+LD
	90wnKDlpyChFIwbAmlp6SItJ8qKN+ofxmHIXN758ew2Y6eerokrDz5PF/VemdLaJ3mJgeZJpkg3
	I0aREAUtVF+tSqnjONsWR6mV5vb9mTxhlmMjg7rxY2wZsN8ZBu98s8tdrH9/D3plmponhOfS5hp
	HhH9rOWmj6GjBPdNGOiazS2Ol/VeH
X-Received: by 2002:a17:907:9624:b0:c51:cbde:cbd7 with SMTP id a640c23a62f3a-c56a356b625mr473095566b.17.1797611998003;
        Fri, 18 Dec 2026 08:39:58 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:57 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:46 +0100
Subject: [PATCH 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM bridge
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
Message-Id: <20261218-px8618-v1-8-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=740;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=MHfM2pO6WfAvVVaXukpgds8K4hj8Z9/KKyfitRzX2v8=;
 b=kv5ynzZ8AtzxFoBz2NgQtZuVTfqDMx9nrzbPzwfCj6N9Y2RUrCV/Nr9lYdTYlGD1HnXFm+QGY
 OwXxPOy1pe3DkYecw1tax8WqsPlbkAalBxtgssntyP3EMvA36cQTr3k
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5b96c852b4d9 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m

-- 
2.56.1


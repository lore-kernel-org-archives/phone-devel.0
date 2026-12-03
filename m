Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326609;
	b=cLyp484w+4601dscZHdcL0nmtLVodUJqD6fLNrQ9XE2mb5qjHGTwPeRJ4OdoH1s4Y/Ph
	 qnH+CZS/XYBagClDU8zHGrzkZMk3Jhyj3JyaaPNjHXNAbKL1ryC6pL4Z9AQ+BxZnYsvOw
	 YJnGj1ayVaH4EkYa8VKwaOMq3q6A3+WRL4bAblki1oaPPBj9rvIQJSZ9TfRZYy/ldEtIw
	 FpmPRAfdUzp0Upvpc9GYcL+1WePCEiO25YRnsvpkkKXLfp17Gbnt1ernxHSSNgkDmnWRw
	 42TdMmjZXm7csSxpzIuvhk6uKMvKQFm7WU/k+75BcrdKMSTfC5NAwYAX6aEYeww8KkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Ezl5IU8oQIy9JhUodA4kLq0UFMYJKar7NA4oyCG/u1I=;
	b=q6dsAED3WbeBHkT+CfotJyRXJdQHog3Kdz3KRkRNZaOqfjWkFgh0l/3PapA4c2rNyhNw
	 uVyzXh+PcMRtSb7Xy7M3z0vyl0fgeRrhitNSRo209fS15fWNnQcDSjEj8a1dyDVBRZ61h
	 1FXAdRq331T8u41gDSKaNxT+N56ZxmjnCjV2NUnO/p2hMrb1fqFQhlVhBJO4TfFzkFoyI
	 Toerz0UkERjEFsvZ+kJJokbXgatAvmhUE9oFYVVDqEgWsnKgCnH4bgUKQL87CRnKv2jQc
	 gpeT1lRwJJsMf9w6BTLbEPfYGiGig+R9GA5pVYrSwSxL2SowlX2TXs72zqQ03XMA2MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LRR4znlo;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ACF606A6A0
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 19:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04ACF606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LRR4znlo
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so1197275e9.3
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 11:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326607; x=1796931407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ezl5IU8oQIy9JhUodA4kLq0UFMYJKar7NA4oyCG/u1I=;
        b=LRR4znlooI72wuEkbIVIFrwkWsHmiYfUzkIRxISrJYIV5qyySN6Jll1RbSnG1/u7iA
         tyjpWtK7Cd3MymY8whAJJbmf3ra4DtdbYeIS/TC1J1MRmmbYQSLiv75YA+mLG4v7ByA0
         6EQEm0bcPAGi0bCTq76tC9QsYJyH2+BHndn99Oi0/d317VpybzomGzbpWvpJ85eG8z9j
         9iail9VBfOD8sgCxqTUdaAerz509829TLj528vSaC31iXVdM5JoGuG2kUlnhHVkiL91T
         /zxiua7TSxRDN/ysb0hGsIo9zdItlYQHL0dLOv4YqQ2PwQW94I0Hycmb/UuRyM4f1Isi
         OMsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326607; x=1796931407;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ezl5IU8oQIy9JhUodA4kLq0UFMYJKar7NA4oyCG/u1I=;
        b=zJqiJEKasqMCzSR6C1yNy4RS1AH/QEX+GOLqB5goKmMBYFLqlkwkydmoT4Q9ZUTLaD
         ZtBnXrJhVUa5UAbqQd/txxnpC5DOawjpJD6759x6lTIYkIlN3PgdtKeZj7QQNTEiU/Ol
         /tI93ln0n+1mwIbVhWB5J9OZPacTAK9qVD76u/x7wgxxCq+1+ZoYF3VcNYfCFzs27g6+
         1KAkVSzxFceoCjJtXytQn8Z/wAw7OKYfdaJJOmmT/UZhtSp++HBCVcnw+f7g9f38UwPu
         QuXF2omQRzxpS1ZMdyRqlsOkJ5DB16pVj8mAdYCPcQ71jNhgFmTz3POj2wtoDf5eoiPc
         ChAA==
X-Forwarded-Encrypted: i=1; AL+hErG4hPLd9Hf5QL90aHi0mml6ZCdBgJTLd2K4PaTgHF26y36vDrF+dhljt+m4jLe0ywk3fnbZUf75NFXv5w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9oJg4eyc0g71CHSyLz3bMb/6T26BgXQGanX1DNj55avFIfKsWa
	e8RW6JBLPqFZOugITMIJjImRazAM4psrg78t9O0t/6OoX0n60eIAUKdv0H79neex6TQ=
X-Gm-Gg: AZFdTZf5lcZdFBYDKdMfHic/fAKolarjJFdWvmt/FEYNwvt7GLa76rBUQzgsd4I6z6G
	X316Mvr/hcfx2k4ER9EtlSA2xwiD+grLnEXq5NM9PPJ47NaMPIEfi4SgVHFFqkrkFDih+9TSTFa
	loyYZm60cIXlzSUpTAtQkmBqUwc7hprShWkQ3H1hc18Eq7Cq08htU4zQk//9X1vFYPcYHqzsYhn
	lkgDEEtbRaRCHjN5V7Ll8JIlx+XI3i0eDsdE6fBxRTInBQkvR/bBWTNuaUXJ6QDqMxpyfupdn5k
	vmNP4/DyKfHvIloFWoiC5w6lN6O7xBK5L97tkDrczZp7WA5/r6JFroUtFHW76DSOaOed7Wr9wPu
	j+mhczEIl1aPLbyyx88bRgky5+Z7JAW1RvrWs3OlVea83g4wbJEV5YtQrtLixalh01AwWLpIkEu
	0yMbrdiD4SShkDwsWKZmkL3SNI1YFI0xWhDH3JR1ds54ggeo/TfOA3YCpxMCgY2LalSOJ+8iqu6
	RqXq8b7HjNHcCGHX3Oh61HFZVbTp/c6Vdh5MOIVIBVplsVx8HoY2LyF8rag/c3fp13AEGR3717e
	S+x8abfhIBNfrDbtdBqnOPXQzdkTPq/AfWBZ7aQGxBZbGIOilQ==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bb88813444mr1017697315e9.27.1796326607405;
        Thu, 03 Dec 2026 11:36:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Dzmitry Sankouski <dsankouski@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 David Heidelberg <david@ixit.cz>
Cc: Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Petr Vorel <petr.vorel@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>
In-Reply-To: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
Subject: Re: (subset) [PATCH v5 0/9] Pixel 3 XL display panel support
Message-Id: <179632660653.1541542.12377092224886458793.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:46 +0100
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
X-Mailer: b4 0.15.2

Hi,

On Tue, 01 Dec 2026 11:06:57 +0100, David Heidelberg wrote:
> Introduce Samsung AMB630QY01 (Google Pixel 3 XL) panel.
> 
> Includes refactoring and improvements to the S6E3HA8 DDIC which is also
> used by Samsung S9 (Korea version).
> 
> Patches 7 and 9 switch to the new compatibles, so they must not reach
> the qcom tree before the driver patches land.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/9] dt-bindings: display: panel: s6e3ha8: Adjust to reflect the DDIC and panel used
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a16d739987d029d76025e1a57a06cf63ba1034ae
[2/9] dt-bindings: display: panel: s6e3ha8: Add AMB630QY01 panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/081bedc7cf324211011ea3c77e2a1ce47c826c72
[3/9] drm/panel: s6e3ha8: Introduce AMB577PX01 panel compatible
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/9b1b064eb3c7e1841e3a34bf59283a4c2177659b
[4/9] drm/panel: s6e3ha8: Prepare for supporting multiple panels
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/f092969d56bac4c31b4ca5dcc8ee4d7dfb28a494
[5/9] drm/panel: s6e3ha8: Correct the polarity logic within
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/b42a60aeb1391e3fe1008f190af35d8b6435c826
[6/9] drm/panel: s6e3ha8: Assert reset GPIO in unprepare
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/d50fa31a7069000228bcfc6ee7e507b97cf8856c
[7/9] drm/panel: s6e3ha8: Add Samsung AMB630QY01 (Google Pixel 3 XL) panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/3475fc73c9382a0bd3d54632a7969a3aa7ce5835

-- 
Neil


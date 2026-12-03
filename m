Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326612;
	b=FuRN2NO+qtpwpNGaOrCFGkdn5GdY9k34uUOCyiDHvdnz5xE+I4zMwFZYoFvMt+Gbgjsy
	 zvQFKE/L2GJm9RsZKO6gMSUiuA+UIpgIN7N8qBZ/9jrQeFjzirWVG5ipVe9b7Ew2GWzxe
	 YCWTQKoOD4WpCkf0DMFcXnrc+X00Ll8WA+vqXZILCJ72c23k9LmIlQzZoXa+IFLibhhcI
	 Z8Uj0YxchW/KnL77iVBVCkC9chDDh8umGDsikj12qhhFMq9RnMb61E+RVag23C2j4Qd1u
	 wEyixtew/PFhzqfhyhtZMYaIYy+3xJ4gHqdBUvePRP3OZYGzz4CRBQQMaNH/zOt/2ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=tA07IC8OB2afDi9BhpR+BPuDqy0a5jR9kMPeR1BoTiY=;
	b=XB1EFLRk7XfoBXYUX84eQZR5TDsAjLU7vEuEntc0mMvvmz5eqlFXhOSz60lQCgD/zCNT
	 wjHNmDOaytJOSTt8dqrkhLScvdxHJMvpgFqA4i6zUwDL5mZxH3WoBZXGSNgaCae2XXK0M
	 k5UfyuMHZWEfML83RoG1M5q8V3RkK57XGy/TLkC+QQuwOFQWEM03WnOCW+rtMr9FUtQrn
	 B8k6rvYPV+1eGBfdsbpgyfCtz1/Jk3SKXDW5IqRJQaNQa0xgq/hMSxWUYB26O8YmvLfGv
	 h1/Y+1biQaduciQyFtbt8262kyDMG2SVpuoyYL0AWw8qCIRcjtvNX209AcPalT0WeMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=exTprx2Q;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BD260A2628
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 19:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BD260A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=exTprx2Q
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492690dd5daso177481f8f.1
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 11:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326611; x=1796931411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tA07IC8OB2afDi9BhpR+BPuDqy0a5jR9kMPeR1BoTiY=;
        b=exTprx2Q11LK7GGlTZ7O+rYSPgmbhFKxxiEHbQYmlfmHTPJhTi8nQ1h/LYnLH6/aG3
         +dO0KF2Y7nzgGJMlAUSvN0wPrA9pyKoI3FPooui9Mr6aLNioK/X+kE141wkeLh6CX2eZ
         AMVxlYTvfjnr8HQMI9a+16TQZ+Sb9+dgNfnyHa9DEfquHQbANlCR3oFOmWkgRYeq8rAg
         Sm6wfOy0YZTXNGvqogeBPNUomozI1eX+pqj4zy/OJFFczRl9oYkux/DDj2VlpHG528Aa
         gC4NQMTjg06oEpVupA9pO3HXM6Bc0MEQT+T10W/aImk1ahe5L33McWvWymDUcyLrOvCH
         5BPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326611; x=1796931411;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tA07IC8OB2afDi9BhpR+BPuDqy0a5jR9kMPeR1BoTiY=;
        b=unyXyqIRWpPsTiTZ++Cx1obd8tpkOsGoe3I2sv8Lfw/lT9qe+ztEJHqP79LFVIgBV9
         5O4VRI2/44/N7fUBxg2utelttob/DKf6x1I3WWFVz5hWJ4ZikCqpKffp9aUhLklp5mHK
         /1iSvIHksY5N14VvI00HJAO4luCPsOVJ4z7byDbZoqVi8L0adxg1szKz/xKfbjSkFc1A
         Ai3IY4bv+rfkSJ3ZJwZ8DpahWISioMyrXdjNaUHr2q4zxkXb13bugzXkSV9dLwYHcBnO
         IE1A2Kda9rMBUMwjw92wC8D6MWkd6Siai9X9WKJnvba/TymLcUppViVj9WzQiJDczrkJ
         N2NA==
X-Forwarded-Encrypted: i=1; AL+hErHMR0e+oRpVZRYWIpKb7VZpZS4Wg+1pqFFYFP9UZEnnTAA9+x3gS43keXjifunMcH+F6SBsRyoTyiHD4g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lc1aZpvqSYp/uAbVRGGpqgaOolfOYid69FwYMRCieYUjiK9kd
	zTqiWPt+OwLhwHz0SDqwEp9EbPF03Qq7cZhGWl8j7rXvsxjmpyZiO53SoCMlESHMzm4=
X-Gm-Gg: AZFdTZcWvkA5JCAR6q7unmb/ttjy4py11TA1sjZJ4Xqm6VQmGA7CmCzmtBVijiy66hJ
	feOFWWt1GAY+nmqc1KLXteS3fr7UCGAV+R88mM3l0X1bGI28fEFjlZo2ngW1M9lubvYoLWn2TlT
	uifwxdR2+aAWXXpQtXEpmUj82W25vwqyrWqzdHWa9pny6LW5bXlP3dbJTUISTGCE0/cQIQgBkg0
	1eDleC/q+r4J1tRwfa9uMXJ/kF9chNoYpGGN35ol1XB9u3vjoWtr4RhK3NnddL9PJwYiX5UC9MZ
	In9N1YGpdOezGhnNn5spvty0m0a89C5P87GPk623RWCJo2zEt4GwN3jqXdtO8mCoWBhG9ujLYB/
	BqAarsYSnHGGY65ndyp8LkPxweJCWkH0mjbw1lubAQqsliPVa3Xd7lXkPQFKMMSkvOpiCx2zUb5
	J4UuDUlmpDQ53FHKUInRnganhys392v0dQUQJDWaHG1sfFpbSmeNdMAe+UczrFI1aT3MgEngkZL
	KZNbL7zdv3JsVn+nreGpagA53Yc7q/32OJ5G1nxhkd/pBcKZS3He0ZLou0H3KVq6xEtPRUsYiQ5
	Zn+qj7JtpdMx9U+kadgVcVNTxzS5vXaCdB59M/1t4/kWO7tYzA==
X-Received: by 2002:a05:600c:a087:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bb887c9fbamr919847495e9.3.1796326610851;
        Thu, 03 Dec 2026 11:36:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Jessica Zhang <jesszhan0024@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261123-vantage-panel-v4-0-e9c2f15b318d@yahoo.com>
References: <20261123-vantage-panel-v4-0-e9c2f15b318d@yahoo.com>
Subject: Re: [PATCH v4 0/2] Add support for the BOE ILI97680A AMOLED panel
 of the Motorola Signature
Message-Id: <179632660999.1541542.11754613581696231926.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:49 +0100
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

On Mon, 23 Nov 2026 00:38:33 +0530, Venkat Yadlapati wrote:
> The Motorola Signature uses a 1264x2780 BOE AMOLED panel driven by an
> Ilitek ILI97680A. It is a MIPI DSI command mode panel with DSC 1.2
> compression on four lanes. This series adds the devicetree binding and a
> driver for it.
> 
> Two things are specific to this panel. The DSC picture parameter set is
> written to a vendor register on command page 7 instead of being sent as a
> standard PPS packet, and the brightness range is 0 to 16180 over DCS.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/2] dt-bindings: display: panel: Add Ilitek ILI97680A
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/188876601fd211ea57c8507634410bdfaec7cb0d
[2/2] drm/panel: Add Ilitek ILI97680A DSC command mode panel driver
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a5646fb87c1c70c9da9f2f173029d5b6cd4773cf

-- 
Neil


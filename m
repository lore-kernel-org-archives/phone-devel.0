Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427406;
	b=u3lsmYRyvzjgrBOpRuvrikuoIDUmgNVEcGDI+nWVaSmwO9qxRNtEpx5R7pZ23hlCrFSD
	 ehN8Q9tHPNV3FMG/2q5RSioyrsq+Xv2N9AWVvPAT5tiBnM10sM8Tw/oiytZRnZb9Qkpiu
	 IhWqqWsjfQc9JgtXl4DqBxqpQWHypCEyP0As/tgRZdkArRD2RdO9lagjHx58l2KPOjjAF
	 MisGe8XIVsN61USL+iaZ3LFXTubNXq930hNi0lEtkmuUcnyrOENIbJqNHrCg5bze8B7gt
	 4cR8NOWhtMV5xG1sjGmDI230KV5LSBXZ4OiJU/d0jn2CkvdTvrjbLpxp4chOmOLCGHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dIQHb2zCRouX9IdoRIuB4TlAovodn1s5KSKTTkDqFbw=;
	b=ZfmlTHKfYhaDQsR2oQcSca2x7FjGWwps4hmshVV5MnDdK7PuLGZPRti296IfhWNcAgms
	 /sdrveZ2QNxdDNle2E7fN5DZkuBzy0MMkt4gKMZ/JurbsstHnc3FQ0HALsOc+GNTOUcme
	 x3cRknavGJfXibkVb0ENw7Ko4zngFn6p124ZhXapH4/Lg171ydnfqceZ0/wwLnIm5Kta7
	 go5oqcPHDBmPSDvrVDkgsyn21iFhS4oeN79x2aoT8lTDrdQsEMb+MGYCdiBCVjrMnsaU2
	 MYt7E9mMF6dFU1L148vuR/d4/KJIV08yYs0hvY6u65HLqC8i8Na8o+oO5NAOImZ3Cpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ0TCn89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B240A606A692;
	Fri,  4 Dec 2026 23:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ0TCn89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ED9F1F0093B;
	Fri,  4 Dec 2026 23:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427406;
	bh=dIQHb2zCRouX9IdoRIuB4TlAovodn1s5KSKTTkDqFbw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CQ0TCn89BoBHARFF/IjYiTQdvCmi8uYvozGaimDN890C+iWmm34Se1cKQmqw/DS3L
	 7mfC9/6Lg/SjfO7O9qNiRAkvm/BN3pFbSzwkPabbd98KkxdEx/Eqo2pqwqKbGUZP4j
	 iJgZ8hPigkQjtM6Zl6k/RA8qgLidgjaJuwZWbkELFqr8j09rvtRmMTcn0wu5BcLTWc
	 AgoepZAsOTwk07VwEKUuDHo44bPK0XEt/6qhgE7ggbpSaF7ZcrkAph5r4MM/C4iFOb
	 kt70YljeE8Ko1CTo2zvV6+LzAz4R6jpf65om5oqKlQyWO0jVbaKm+Sy3hEXCvM7sFN
	 lYvU+kUngwadw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Erikas Bitovtas <erikas99876@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: add thermistors
Date: Fri,  4 Dec 2026 17:36:06 -0600
Message-ID: <179642739345.1649732.2517805302554197881.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204-sm7125-samsung-thermistors-v1-1-df7032c1aed2@gmail.com>
References: <20261204-sm7125-samsung-thermistors-v1-1-df7032c1aed2@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Fri, 04 Dec 2026 14:28:25 +0200, Erikas Bitovtas wrote:
> Add board thermistors from pm6150 and their respective thermal zones to
> Samsung Galaxy A52 and A72.

Applied, thanks!

[1/1] arm64: dts: qcom: sm7125-samsung: add thermistors
      commit: 286c11fc35dcd121fed499cbab4ca5f0dbc9f35d

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

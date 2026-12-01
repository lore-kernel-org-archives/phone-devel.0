Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105122;
	b=No7KDtmFDiaTgiRkCQSqwVSKBK72fLzuiZNDnIryripcFRZ2AteVg0x8Cchwpy7Qda86
	 1HNDee2RGA1qXhjWfnxaNOzFhBsQH+4aRnZuyA0v8OldUTYLDkf+6zv+ob8rdwE0bPv8I
	 4DKnHtMJdhCLGUErUVFfk66nR3ffp3qhidmOnKZdvrrbbO96S84qHXQUluuBi+F+k7Wfn
	 ynPbXLF9Yb1CFDrMWsX+cyLkY6J7mQSPVokjFxfW1Y3IfNMsWjB6DJSsbsHnZdfp9zamK
	 lwVfOeKYrew3EFE5LwuVn0NMsbE/K88GoNHmR6KvPpD/qT0DlgLbcelnURni6j5BGyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105122;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rq5lrg5cu3pgf0wujmVJySi3Fjy1uALXt5osI2buuXI=;
	b=JOSKrO2MpVxSMEVS7okR732OcrcFkFCooq9JYdsQ5JoUGAQNMpdaFSJgQ4NSXRTf33va
	 3UVvCT6fxgxmnK483EN00m3mrslDspv31+6p7pJxqUV6oqo5+dAnoaVEgfGtGftGOCH8m
	 oI9Z+OmPDlNNEWZGd5BOtn1HqMyn+eanXXSBxBn1zS7kRoyecY9+TuhOonYj7mRlwpjMu
	 CcitokftJ3Gm/QWnj15mnQzW/x7JVurCYfqV7klHdJIKNFAXJ1aHMVKlpdpiZLDMgZ9+q
	 2d5AvFA0I2A5wG68aTmbr8KwzFGE/CurZ+w8+HEmzh2/qUkOn2HmHpHWJdgI/KpJlrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPS3I0R5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C47606A31A;
	Tue,  1 Dec 2026 06:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPS3I0R5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF10E1F000C1;
	Tue,  1 Dec 2026 06:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796105121;
	bh=rq5lrg5cu3pgf0wujmVJySi3Fjy1uALXt5osI2buuXI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mPS3I0R5MvV6364iCz0HGOLnusA9QT260K4n/9bmjDoFp+U57ZcPBIQfNLoQKWn6a
	 U6kyYIC70B4HNuR4gaWfeuH+vG2AHK2X4bXPwd+jIcHRCFhQI4raAqmD0VoQROgRH4
	 pYPwULeVzjTDalo1G37dvwuTcc/SKJCalc8ali0n7fzr7KH+BHGi3HsPTP5A6wfEgx
	 mEQjF/NbunZSZfUdFcvGZiYAKlIRuYZdt+J33J9phkqXcItqdxkm/4I1bcavEHISH+
	 UOruKk2NNxwviOgj0+TAtuMex9rs46jEZ104n6YFGVPb7hKDeP742kuHlIpJbg8wlH
	 svOxpSbtFal0w==
Date: Tue, 1 Dec 2026 07:05:18 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Dzmitry Sankouski <dsankouski@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Marco Mattiolo <marco.mattiolo@hotmail.it>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Petr Vorel <petr.vorel@gmail.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v4 2/9] dt-bindings: display: panel: s6e3ha8: Add
 AMB630QY01 panel
Message-ID: <20261201-mellow-girlish-python-ecfd7d@quoll>
References: <20261125-crosshatch-panel-v4-0-120adc58e737@ixit.cz>
 <20261125-crosshatch-panel-v4-2-120adc58e737@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261125-crosshatch-panel-v4-2-120adc58e737@ixit.cz>

On Wed, Nov 25, 2026 at 07:12:46PM +0100, David Heidelberg wrote:
> The Google Pixel 3 XL uses a Samsung AMB630QY01 6.3" 1440x2960 flexible
> AMOLED panel with direct ELVDD/ELVSS supplies.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  .../bindings/display/panel/samsung,s6e3ha8.yaml    | 37 +++++++++++++++++++---
>  1 file changed, 32 insertions(+), 5 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


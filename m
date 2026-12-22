Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937058;
	b=gH5QDmQhTU5+2f/+JJuAxA7tTXCLFLWrK02mieg5aWpP1Y2zlFoEfveEB6+hG0HYrcXN
	 kjuR2Kx1PFnXFDgnS7hF30zXQ8zBzQqPvQ0oMOiUP3csIWhJEamU3hmVMtA4QHnhdyddV
	 lKOtuvr5yR6F5dtBwQT4AqEicWGI5MURNUWF08pksyy9iWidouxBS5zHcwFBBZZSmL+/c
	 5InR7V5lLgrAYiJNRZjsTKMrO19Tqv0MNsuKMleev6zCRXtAEb+9OO+tL4X/HVgiGtcRc
	 k4jOghFbPtQIv3caG0F9ePmBGYaa40ZWpLyQGofmFx0rPGfC37GViLEgR3U11RPElXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937058;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4zWGUMeYjTIUd1Ys6Oh+E9XZSP5qbydhvPLnTW6ALaQ=;
	b=QdpRDGQiau2Tv7f84Zk7iv5BS+/74BGR31hJuk6sTZI+X2NdktUPhQn9tBOy/mKAglrE
	 xzUaqWAv/tHMOujlkpBcikyip6UFRjF4Zsu3CdvHPuiO9dX3BawIUXZDKxvcyWL77Ibk1
	 NwRz10xgV3/cbxm4yWlY2WR+QlVYhCJfLJ8xoijxHO6ylqhKBrqazHhydw8pqc1hDrwNN
	 1EzCP+v0huMBtW3wh7M1yoKmbUmJlPGLfSm/udyOW3Fy9UuP9SVNpcWiOzNrZKorlXLVr
	 pPCY88T+NUmpK2sNV1+Xiz0NS1phe0X9WF7eBm1RO9rw3VolxWXtVLEnoRcsAMPJlUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWuSvqO9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814BF606A31A;
	Tue, 22 Dec 2026 10:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWuSvqO9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96D2A1F000D9;
	Tue, 22 Dec 2026 10:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937058;
	bh=4zWGUMeYjTIUd1Ys6Oh+E9XZSP5qbydhvPLnTW6ALaQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZWuSvqO9qcp+ZcuGbW7Vm6t1kI1Pgrb6/8tLMyfH9ds7JAT0UszyID/0lsw6BWhWv
	 cAkxSVoSwtBG1Yfk932FuVCi2Mv8uMb5Ac8gcdzmH3kIkuXH9d9oaAZ0eA6ddN1YY6
	 oObeiBFiB4yO4bBS4K3zvQ2Zy4LWtjWCgA4xIf6ccOyPKulL79fdoDpXwDZrz3LwSG
	 eX+OZLVW5wn5jbEDVdrLsmnVv3iKpEP8COmtWU8YJ2VMpiqyX2xJfCdTXgOXlZwoaD
	 tt7SoXDCwJmYgOy6foFCDb109Uzh5fWKq3SASOHFlmHhdAfXOSjcBnbzEY+SxDSAof
	 wnMs2W/IiOJ0g==
Date: Tue, 22 Dec 2026 11:57:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, ~postmarketos/upstreaming@lists.sr.ht, 
	phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM bridge
Message-ID: <20261222-daffy-benevolent-panther-b06fad@quoll>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-8-ec6569ea3b1c@fairphone.com>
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
In-Reply-To: <20261218-px8618-v1-8-ec6569ea3b1c@fairphone.com>

On Fri, Dec 18, 2026 at 05:39:46PM +0100, Luca Weiss wrote:
> The PX8618 is sitting between the SoC and the panel, like on the
> Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
> can probe.

Looks incomplete, as Sashiko pointed out.

Best regards,
Krzysztof


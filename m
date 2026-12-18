Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589881;
	b=3SDVGzCV9nfvi72fLW/8Zjfzvr9yENatP3dHC0F+KNAkD7e+ztEZr7O70gSqe+P3ElnC
	 vJPlKlLiCV8oNdYtJ5wINXxk6S4cMxreuyxPhb2RT4ai8U57GJrLpo7MPuGPqc7/48EOp
	 L+tZ8Mz7wRbOV+gusHaEVHyvV7Ys2huk/Pq5OUrnaiOgMZgDb4MRdnHFm7oTYFvBJ8JCd
	 h2Al0+gN/Mz96069F0nvFIgz0nuq6dAkH7xsauHEs2q19p9ub4OeTFaEvGll+bLLiVZdk
	 X0uBCKm3hZ7DFwFqUK6+iWcAwYaOMKnlbnYu3WjehKytY2moYOyyTwjoVGRIrqGbnQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589881;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rpMsST/CWObChjg9QCzLIq+uB+TvL6MUaFdDa+RZSpQ=;
	b=28cLBmckNQTN7x/6ymNcsW6EexTigjgBFJ44IwcZY8gSOnj8bS2p+vTLSugqPbU91l6u
	 8u5PMVBPBbA72E02dDQ/mWhtghScQhOcdubz85LVJkTeszTdYCwpowy4sfa6OakKkmz7f
	 mhecyvUbZJ/9rHEhWsGrDo/L6GiSq3qRHJ+2cyX8xIY7I7PxgpxYm+fC10aJj07ea/Kfk
	 RZNCCegIbZ4Z5nN0q9cMKNbY2rw7Cbk2zFj4/uploMV9dPfWjnybnw2ZR122P9qLSJzdS
	 SEf9dl/JE4gUWFeDMvTei/9uT9UPbsqsXbqMbwR+Ty9vNZR8fWCyan6pndYtP8wA11w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJ4OJ6B+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EC9606A32E;
	Fri, 18 Dec 2026 10:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJ4OJ6B+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3551F000D9;
	Fri, 18 Dec 2026 10:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589880;
	bh=rpMsST/CWObChjg9QCzLIq+uB+TvL6MUaFdDa+RZSpQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cJ4OJ6B+NUCQeWnUcI9w/Rb6QCBpAWnFYBKx5hR48daACDQ9IjlgSRa0mEsPmv27r
	 AayZ73Xm7Ycv4yLaPY9neHoRKAcO4Q0OlLrQLtaARDvEG0TH6U20SETq1A3aMsfYue
	 eoxGBzjTO08PZsuQ0xf/N9ZQGnLpSlC3YIR2PwNt5CEgeF52xCsSZpJnBLo8nSZBF5
	 fxFDCvB0oosbudAr5/SV8iugJKVtLzavbG3yRZGQ9zdizuFE2k3zXr+sdXTbs/aA7O
	 yV1doZPhBMKefpNg9RDglK08n9aw2Y/iOt1Y2zpT3MHgSRy/zc1+0UmFDOaC9aiUY0
	 HgrPRlYK9/nPg==
Date: Fri, 18 Dec 2026 11:31:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Andrey Derkach <gabin278@gmail.com>
Cc: devicetree@vger.kernel.org, Jessica Zhang <jesszhan0024@gmail.com>, 
	Conor Dooley <conor+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Alexey Minnekhanov <alexeymin@minlexx.ru>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, David Heidelberg <david@ixit.cz>, 
	Maxime Ripard <mripard@kernel.org>, Rob Herring <robh@kernel.org>, dri-devel@lists.freedesktop.org, 
	phone-devel@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Simona Vetter <simona@ffwll.ch>, Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: display: novatek,nt36672a: Add
 Tianma TL062FVMC32-01
Message-ID: <20261218-quaint-papaya-chimpanzee-4442a5@quoll>
References: <20261215231018.168707-1-gabin278@gmail.com>
 <20261215231018.168707-2-gabin278@gmail.com>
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
In-Reply-To: <20261215231018.168707-2-gabin278@gmail.com>


On Wed, 16 Dec 2026 01:10:17 +0200, Andrey Derkach wrote:
> Add the Tianma TL062FVMC32-01 panel, used in the Lenovo S5 Pro
> (lenovo-sprout).
> 
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>
> ---
>  .../devicetree/bindings/display/panel/novatek,nt36672a.yaml      | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936992;
	b=Ar1ut1KdCY6cYXcC9mhFH9rezWIk8x2sARTHhaAddZSo0e9Y3Vra1MkxlC9EL+zl4PyK
	 8ZZ3dcwkgcczFFowda3yA5c1tMI2EzNtzv2qaRyh5AefqXYJCQQO1B3pJK3mjsOrK7GSm
	 3uVP8P9mCwSiltvvB55DknaFAy1WeOBuMq6+EgeWWjqr/OcwZNrN7vV4X3FzuN6x0dp9v
	 n0BsWI39XHpjzJ4kJkXIXw+CC31CNh5rurRnLNIBG32j4VkCxuCLUHinUvtG1Q982W5PU
	 XO/4ZMoijdBZaQnvUe67iIeGtpmn7bAxjZ9y6I45lDq/lAR1tbk8Pcb/RxzF5ee8iNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936992;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rT8OI13f7WcIf9XalKysV5y3x/Ioux7leHc0tYHQvQA=;
	b=k1bhtAEzjr3miV1VVD99nNXg3tw2Tzj3uQxubmqUBTPojZ06VhchHeTzvrd4r/7DE10A
	 ziM00AEdO+U48hOL354VHZQCdGguj+k64kYovNVECwMfFq4hqRiVM54B6jShMXiFNNS0V
	 rP72PsZpuBpf8oHxyOclwf4zYjzpI5rAUxmlV5zRANNVRVvxiQ8fp//F5l3FP0ApwiKJk
	 7tEqdDgwai6EPAh4LxR9L7cKHo9Jk/hWKTesmyp7E/gBsimryXflGpd1BsIjTG+y6Oa8R
	 DAxiGLsDXuNw4/nS4ejSrZbuZwBgl2ekIS23hq0wV+Lp/Iv1E38dHWrg9cOB694YXRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HV829W10;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B52606A31A;
	Tue, 22 Dec 2026 10:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HV829W10
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840831F000D9;
	Tue, 22 Dec 2026 10:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936991;
	bh=rT8OI13f7WcIf9XalKysV5y3x/Ioux7leHc0tYHQvQA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HV829W108draH+DKoF5INdgKqqd75dQlUoswA9Hlewn9W67cFC/qV8nNQ11jAHSvs
	 9BtcI9gyK69ToDhTPP7Ecwy7rKyzJ04HDAB/d8MkzQCkG8+PPrVsHSUIsUmeNxKE2w
	 CCf7zsiz0+o+0MkI/LkfJlU5H43rqoxVAs52Au8uryVtspthrxOxLzdaSM/4eCAH+b
	 IkguSpyUta8LijYpSlQxEn6J+PxIrGdxFrJsmfsQg1Wc1FbpJpUNM8NhMFfeTpeYLu
	 piB0TawHEtjgC6uY+zKk7tYBF1+EYKORFSAklUlJ69VJMnbM6yA1uJvwivlmcFW5SH
	 LDnApG+FxjpPA==
Date: Tue, 22 Dec 2026 11:56:28 +0100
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
Subject: Re: [PATCH 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
Message-ID: <20261222-important-baboon-of-justice-bafecd@quoll>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-4-ec6569ea3b1c@fairphone.com>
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
In-Reply-To: <20261218-px8618-v1-4-ec6569ea3b1c@fairphone.com>

On Fri, Dec 18, 2026 at 05:39:42PM +0100, Luca Weiss wrote:
> The PX8618 is an IC that sits between the SoC and the panel to provide
> adaptive tone and brightness, color accuracy and HDR upscaling.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
>  1 file changed, 118 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> new file mode 100644
> index 000000000000..bb7616943cc0
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> @@ -0,0 +1,118 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Pixelworks PX8618 DSI bridge
> +
> +maintainers:
> +  - Luca Weiss <luca.weiss@fairphone.com>
> +
> +description: |

Do not need '|' unless you need to preserve formatting.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


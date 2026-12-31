Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704191;
	b=l5v6pC1F+59fDZe4O/CzcA/U7GotjWZrmPTDfsJ4fvFusviw8N+hecLqHq8FKy6jKXU4
	 +d2a6cCNY3WUCbJsHVSE2pIK4ACUgp0LX8VLdCbRZuDGhErN7KFRBV2myadOV4tm/q9Vu
	 0OKWaUVXB781RHbV1/RUdpxv0rUVimYewe867tlxWnF30NiPAL4kaxT9UuhUqutJ2gEIe
	 64GpJH/buZm9u34geXGd048e0lSVs/X+udRw+8HfnwRIK71PwLs93MMXy4CgEACoUakzf
	 eS/z++SiqcXXCtfaNO5FcHL0AKNWdimVmMjQAdIfU9e7+E5QjaPS1OC8OVOBWs5pH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704191;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m8YpXPbDNA9/YDY1VgQZgUgsPVz30Ew5a64n7opCthE=;
	b=pgWh2v69EOkC/9SIFsECAQ0UtBisF4n3ac3av/9a4SZ7bPTCKkCsuLIiRcBi6wxz6isX
	 0bYLvxWxo2HVCJcFCf/iIBucVK0boC6/oDjYYiLuwgT05bI0sn+zWfDgah8kshmmuC0ss
	 GhGYVbMM8dKu5voWeIwcQwHmtp/n0j6ZFa3vKpwCQ9Hj2vKE0qYkLe14JJpA8ISZdCAj0
	 iYQkQ0ivqi++58hZKvGqbwa+HwQVFpu2R3bscQs6O+10DDHPznsOsv9AdUHkFYfhf3fL/
	 WfLAqCIjsqNDGYQNYVFAtN480gEwy3/ggLEgZ7NRlZF/prP2diSHxt/aVMnOpGjwRog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnMws8YO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CA7606A31F;
	Thu, 31 Dec 2026 08:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnMws8YO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E0311F000DB;
	Thu, 31 Dec 2026 08:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798704191;
	bh=m8YpXPbDNA9/YDY1VgQZgUgsPVz30Ew5a64n7opCthE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bnMws8YORZVjSoy1lJqDz2VPJNvUfDZHkTThUu8pmC5wHVc9aJs1KECdXu91d/36d
	 vXOjiSCvIiBXeAE0FMYW6jtem+ujPVH5YXuALbsPLFpju+EWzusl13zeKD003jdpck
	 jSb0Mp3hEabCDj4+Ua4flVuEy3oS3DjjjpIz2xrdr7RnntDAx1zBt1aB+Y5abBrHIb
	 CcCm/SGdI1JT8tqmO1P+DMsbhmuVzBtms7FzdBA5/Kai04XE7gVuITVMw2jctJTtnz
	 m/ICHe2lMVITvt3fy+GqO1B7T4t1NkyHK+lQUUgcL71oKIyuttIBIGYnoSoHit4Vuj
	 RVL+uEYYfwc5g==
Date: Thu, 31 Dec 2026 09:03:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mathesh Velayudan <123v.mathesh@gmail.com>
Cc: devicetree@vger.kernel.org, linux-media@vger.kernel.org, 
	sakari.ailus@linux.intel.com, krzk+dt@kernel.org, phone-devel@vger.kernel.org, git@apitzsch.eu, 
	dan.scally@ideasonboard.com, linux-kernel@vger.kernel.org, robh@kernel.org, 
	mchehab@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v3 1/5] dt-bindings: media: dongwoon,dw9719: Constrain
 sac-mode for DW9800K
Message-ID: <20261231-gleaming-magpie-of-thunder-dd7baf@quoll>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
 <20261230141404.155589-2-123v.mathesh@gmail.com>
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
In-Reply-To: <20261230141404.155589-2-123v.mathesh@gmail.com>


On Wed, 30 Dec 2026 19:43:59 +0530, Mathesh Velayudan wrote:
> DW9800K stores a 2-bit SAC mode field at bit 6 of the MODE register
> with default 1. Constrain dongwoon,sac-mode to values 0..3 with
> default 1 for dongwoon,dw9800k and move default 4 into the else branch
> for the remaining compatibles.
> 
> Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
> ---
>  .../bindings/media/i2c/dongwoon,dw9719.yaml   | 20 ++++++++++++++++++-
>  1 file changed, 19 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052125;
	b=kfA0ql0NuQ43WH9piJkkysrz0OUOPkEV2mJrvILPmxjTsa9hxlZeL9/2ToOguybTxds6
	 OfoUQ2+EwNdt7di88NbnW5YYenKEb5SmR67gLKXnzj4S6GdGwk74yHoNz+0tPwd76usHM
	 l1rKCxLqUFe8orCl9sMJTYNMoWQN3Epewml+tlCXidqvInK9WJAAsAKH3g6fZ0OZovPiH
	 ojV7sR9EHZA72zgqvvQJ8MJ3ib2CqyXJZp+tI+kL7DKqTuU16lhTpYNHx94H/DSiYcEmL
	 iyVL/7ildMvhTJg3f0dBE44cL4x+5Hi3itvf6qnpkG85VOD0FJQtkdFP1fVGQWzHnYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
	b=Lw4taVh6/6ihlFTJRKmXwsOziECUrEaznRvL91x5t9oQ5F7C3cQp3h9M5BsiHUbGZaC0
	 FOvN83iok41ZVLOwapQ0pcla2QffQKY5Mn3jPhqo7mHE4uT0geWNyFaH7L16cvgqBGx3R
	 lneGjSacdK0kSzyT307U4ncyI9fJ0f9dfHAegOGH31BkJ25jZtxTV54ZMhXAPPgxAZhHF
	 ZMFnR/DL92/XZBc55d40XuHd9nkFJb+Ga3m8IJguTw9xEGpahzHbXmJOHIoNRsh3wFGpl
	 4K/0Ki/lV6Bh1S9bfz8/6ZLrm4Auq/NxOusQQaWrsbFZtqK+GPAaFHprE7nRJ435JxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdjVdZsL;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1023606A69A
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 15:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1023606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdjVdZsL
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c14a204305so7098712e87.3
        for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 07:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052123; x=1796656923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=BdjVdZsLIe98ozG2oOa21RUnBu3YM7ko1ypV670QR1lTMY9JtULb5QPyBsE83z3J12
         wnrlnMRtVgO9GAaU3QnJuzJUZIoZp2vhoLPRil4LEAdh48UckNS+NygPCCG4T2xDRXe2
         4emCimJc2LW46fI+iDb0Zi76RspnW4tifXYAXfBgsR3pjcV4GMZy8XfwQTnuHjJfbhFb
         ANcPJSUZcWUHFY9DghRdd9dZ4D+5LQmAWL06Uw4loErDK0mTaR/G2c0MlHWeTR4ieQ5G
         Fal/xfBTFOlTYaanKzhOxQp+VE/8iXyNXRyYtEWmF8jw89jPUNghRGpqUberx1WyS7rj
         BBgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052123; x=1796656923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=DCVA/o3YG+w8nLtvryy3wJQ9yKePGfnr4J/Vi2aca4NTxIobzni4oQrc8zVLp8t40J
         kjVk8vnf14pPtDMpk+Th9e+8gK7Ae+e63ggORXVbCA42voxA5nx4TtFiClPsKrOX0DAG
         sA2hvM38sq1xbM9AHVNUMhjmrW9/lbQVB4kraj3lIt1B2lrqQYuXpA3k5tL515GftxFv
         Ds9w0h3zD7YOWA5dkaDlaSnuOSqlNEMj2MZi6O1QBkzngMB8/tf0cGDlzmudyNNXkuzF
         /NanAHMQWPyywabRQRatq0y4INF2qZUrTyoyqwrhSnIOdE7bcZ+GShpi5+sJ/lmhwGRu
         zD7Q==
X-Forwarded-Encrypted: i=1; AL+hErHC8/qcs+AJcRJNCxxBXevPXhrNInvu+N26JkqQ33Mqs2It/FbnFMMhX4AKNPcmwbyBLdowgF4/fgi7ig==@vger.kernel.org
X-Gm-Message-State: APuU4Z++gMzIGLd6Lsei8ebiK/3F6VeBFnPl7hJseTTUH7Xnq6Mbb7k1
	jzeCYF8c0NmmfGW0mnQm2r4n3tQSgXNdg8JtTLwUMuU5wp+A7tmolRNdAMWujEi9
X-Gm-Gg: AZFdTZdkpPfqVrYETDdoWfNl94Ncum2HNfPYMNMv0CaqCp1LlYIqE2WvvzDQjWxvq1w
	vuJEY1OX4ZISyrAWgk5Vm4sQD10vrqjfpJUys0azDHTFPWYEUrI6NNR4lAW870leX20azZdyF5R
	Q9Lyw/6i+CUMfJA57Yoyby/pkJtPX5vXHf3iNywH4mVpSXFxYeY2PrbanX9H7GNsvAlArs0VFZG
	wfnaad7jmbYs+bHdbPMlKk+YPXTIfaQ5D4PlKoeJMJFs1tZkMxZxlb2CjzzwN3IbSZZ/XOh/mlf
	odb7kXLVGbVFG/9j/Iz3rNzTjCGpTVjI1R4am40ccWrfAPI2ixEkV3vs2pBYW/A63fFg+PdIt+5
	+keXpvVvf1GKDH5nBrSkmi4zt7Co1BcaCHaXIpD6mpc9y3ouhNofRGGFU1k9JoS98IGh+XuYsYU
	l1sMx0jkxwtclXsBF/+8618qUJB1xSjHx+rbTe7yAQC1qXhgcwMV7y75qcgdWXtmRt1uOz7IEsd
	LNHeVe/UGrWjI+bY7/u9jmb/pk4QqIbjY3NDb7uaXpY63gp++caR9vJhxEt6Cu7qYydR4G7PFHy
	ndi+BqGvSQGMQPs6Hl5BUmOg4WmjqDcC3objaBJbIJQj6OCLvxAXcZ5voYXkKGykrLhxF3Y3B5Q
	ue/pHqeSL4ozmF4tw49zlk2gO+rOUphabuc29KvWUBDn5tBKVQOuoCH8lrhYu/AAdlB1/K8jWWh
	4A0mMIi1dkRcsyWpeTmI/0DJCutTCB/+PKxJQF/crK+Ig0ocXJRr1m
X-Received: by 2002:a05:6512:304e:b0:5c1:4d5e:90e2 with SMTP id 2adb3069b0e04-5c1bc7c9f7fmr8785630e87.27.1796052122645;
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 17:21:56 +0200
Message-ID: <20261130152157.1120287-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 01:13:50 +0100, David Heidelberg wrote:
> +	return pmi8998_haptics_write_masked(haptics, HAP_ILIM_CFG_REG,
> +					    HAP_ILIM_SEL_MASK, HAP_ILIM_SEL_1000_MA);

On PM660 only bit 0 of this register sticks: writing 2 reads back 0,
writing 3 reads back 1. So on PM660 this sets 400 mA. The downstream
qpnp-haptic driver also allows only 400 or 800 mA here (ILIM mask
BIT(0)). The stock DT of my phone uses 800 mA, which feels a bit
stronger.

Other than that it works on a Lenovo S5 Pro (PM660, ERM motor) with the
8/9 node: rumble, constant, sine and custom effects, gain, and unloading
the module while it plays.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)

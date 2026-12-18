Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583464;
	b=wGiKUDX44eSawk1c/BjVIy76FaGiKncIt0PzBS9v9LqnClWen8haRlA4OVSMB7eAmP5M
	 /Na3f7c9oliN0CfTu/eCHbK4IH0TfYnVFjfNxVUrQotjCbyTO0FMQgKjhCAdTOs/1yVrn
	 6KHq+2fldelWFShPmBp1wEfRJGgfx2fWoW44fa6x4dcUoC772P/CmDokqslhusbC5vxzZ
	 cmDeeAhOQNNmehQxlkNpR1AjRXVomxtOMP5Y6xBo6Nn4q0PQkUOkbc+yb98RnPbhmBsUh
	 bUc8wYw9FZfMIhoWUJ8++C4OJBC6yCg3+NrlKriSLcK+BjKHUlC/+f4kxpT8TrlMR2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583464;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lkw8sDeDn5ocHDKniNScGfuOUi1ShN47r/LeZryDGyk=;
	b=JN0Kah5S/h4qbyXRVlFIZpiJ+iS68RMODaW50LgGImEoyZO5AgyhKMBVKHREFizWJ0ZZ
	 ez0M89XLRlYA48NYKDB9Hldag/uqMVw2KBUVDQdRpXfBFvLyyPP/DgYoenp+F9P2ayAV2
	 pwEHm8zraIM5bpEdd4E72XPWWzPIrETOrj1UA1vl8T9P87NPiISnBc9o0P+9ZdS6UE0WS
	 IBbSnTZKkAOKtfny2NzTDFAzlXVAETOiW8JYRnlQNF7fp/Ni0Oyb/4bQpUGiP9RUI/0MY
	 ja5jzS8U6J7+/AE1cO1LMxlX+/nszCXdTGkWgrL/NlHF4UFOeOx6B1iilDOEyJPGKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMQ2lLXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5297B60A382D;
	Fri, 18 Dec 2026 08:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMQ2lLXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDFB11F00AC4;
	Fri, 18 Dec 2026 08:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583464;
	bh=lkw8sDeDn5ocHDKniNScGfuOUi1ShN47r/LeZryDGyk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DMQ2lLXWSGwgas1paeHwDZbNP5+I4Q3qfWmPEhSCvUECMIHiyQsqbWwQ0YMBfNITf
	 nhryaYqJEGu3WbR/5o7Ouj9/ViGEpAMZUeVmP0iwPWP7v4BwUb7vnhC5rzn7LRQ7pG
	 1muVRs5lxNWo63EZiha434b1XXa42I63IEaGyWPWz7mOPidwqgcxHlXigne5G+BCCM
	 tz0aYv2groSe1XnR1nDYj3fkx3/Lxv75idz2C91ffpgu3xyfYOCnN5/krCWHCNrnlr
	 VY3ONl0ZZ0jHEsLhYiQiiWsw8afohDocIM/LUiBlJdLvgEadP1NyldUm9HTxug0v0O
	 V8Eppu+LoMcdA==
Date: Fri, 18 Dec 2026 09:44:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Frank Li <Frank.Li@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 05/22] dt-bindings: arm-smmu: document the support on
 Camano
Message-ID: <20261218-merciful-chinchilla-of-serenity-eda72a@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-5-05cf157bf454@inferno0230.in>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-5-05cf157bf454@inferno0230.in>

On Mon, Dec 14, 2026 at 11:06:23AM +0000, Aditya Choudhury wrote:
> Add compatible for smmu representing support on the Camano SoCa

Which SMMU?

Best regards,
Krzysztof


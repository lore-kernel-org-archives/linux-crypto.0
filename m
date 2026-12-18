Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599149;
	b=X+h08Qn0GzO+rLilWI0WYzXhANM/iQMAfr3dqtOE93816dphpgxDJodOnaxzUAY5TKAW
	 2sFqW4S8zKEQl6XP8gSVxagkNxdXRHhFxchzeE4Z3BGb3QYPWcl6iC+iMLuAKkzt/Ou7u
	 IuM7MW9cn5oHlwal/X3yYbbMzB7uRBV0n84DrbXywxWniyRyAOWg5CXrgr2awvz968jjv
	 xij1zuab8LN4SoMCXRGDWKOwQKzTaJbgu7C/yniTpYozJwUYKWPYB9E/JyJLFX7SBkfMd
	 0jgsoUGIGK1Epy0e1fmht6DE0sEB8Vd9IC/p4QxYcA+St7vkaZlnA09XZPkxlY3aVtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599149;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mjVLmdk7JCltzYP4qzW5bhkyZ19kjK+cHoh7y1S4EnY=;
	b=IamsxzGcvSR2NVvVFzr7/QRrJIuMMaore/6qdY3c5m7Vxjulyv1nKEIE+Cu0TqhAwJxq
	 Pg423eZmnL3qXxNsD/LP+Tfub+6m30HKcDlWmT3Ihsm8j1t8GVbWcZbpRniyig3z7t/I/
	 s80uKTKG/qeEgL0XGs1zLNgFL4VxgaubVn+VMelKfNM4vuiNqrNmSA2QLy45gwT+gCPSq
	 MCQgldjmbJNjRLTaK+CxbP3BG1bt+AB7eGC0ja9CD/JMQ9XPQCYW2nrcm4hSod3ydEy0/
	 mfpi3T1hf6V03Rxn/dQULYv/Ioe24P/9RX6717TFvVmU170vHEqkX9HdtunWr6XnC/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S82kGddv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D2A5A606A6A0;
	Fri, 18 Dec 2026 13:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S82kGddv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D43C11F000DE;
	Fri, 18 Dec 2026 13:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599149;
	bh=mjVLmdk7JCltzYP4qzW5bhkyZ19kjK+cHoh7y1S4EnY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S82kGddv2tV075ylnG8ePynm/BJKFj6wI7DU0OCCjuiadRMsMb11BfxW6GBMreC15
	 pCr7WB8RhEC2XbdA/eQhUBXP2z5yBKoJHu1CPgorlU/V9ctgpfwSRZnQ/U9ZjGNWgK
	 yV6xyJtEVHTPxVmxphdxnUSCwY8y2yB4NNZ/UY793MLGDhoGuGOK4KytIDN+I1YedM
	 7keUcGMJyZbb7+nCOkHh7kJKrO/7GkwFE3qg7YGyoL3PMmZwElHK5u7NtwZwx4XTlW
	 MCm0l7gWL1VluNqGtNCuEW0MvNHS09LX3o5z+gflnNj3VjnQs2qhvYgQW7qfpL+4I9
	 Itx36bt+JldtQ==
Date: Fri, 18 Dec 2026 14:05:45 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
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
	Frank Li <Frank.Li@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v3 03/23] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy:
 document the Camano QMP UFS PHY
Message-ID: <swfvu66yucshxlwho6cgr4i4jt5cwylfgfdmbs2hurw4uhepgs@2nl5wo3fytbu>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-3-33971f121835@inferno0230.in>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-3-33971f121835@inferno0230.in>

On Fri, Dec 18, 2026 at 12:25:00PM +0000, Aditya Choudhury wrote:
> Document the QMP UFS PHY on the Camano SoC. It is fully compatible with
> the PHY implemented in Milos, so use the Milos compatible as fallback.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

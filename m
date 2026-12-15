Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341194;
	b=Rl2UB2hWCX2BO/UTBPa6VWjMQYZZijcdR1ZNGzTFZ8fILwTet0ymtVbBBfK7frFJqQ1j
	 9KV0w9y0H+ZpN4S+gwI+uNV7PwIiCM/23KP6AB6BdL4RgGl5tZcFn6RE1BK1o1avV5pM7
	 GYNZGslzWql74C7IEyHbmMbezjhwgqz4MZbos9ZuOa7r5FcfmgrznYrh7IhFssuv8idp1
	 bMNuw2+n43dCadAlRwKYxvFqElfMmdGH3HUvGOBmvBsOMKF19pMSGN1D0i29LEs9i/sCz
	 q3CjoU3AN0FyWuQGkRMuioehKbWe1Wx8B18Te9XQgVLeCr+Mu9f5frEXNuijATHOwBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341194;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A6F7DZ5rhKKsoFsjJ0MNH6jnMFdvRCdduOOE90L3qaA=;
	b=O4stfVCvvMIu/6XLrltsnhHGY9sXAk/en7F0sHTyBj/aSJxAUMNb+tlVx9HB+b2iIvFJ
	 6ehM23klzKTyoZx7TCsFutsIQiqwdZnE/fgO5st+caR+36Y8o+kwWrJ4UXazms04KHJpU
	 n36Tl4CsjAZ3+FxtJp+zNSxjq2GlcIBIvdBPqiDhwynGZAXDm2hVzpvWfirkBDzVJnyib
	 UrUo7KPMlVdg1/K9rb800iqOUd6wQ2XsL6DeYB2XDG083iecR61NIioXxr2YvscajFirZ
	 mEnhQbeU+vTq8CyKDNnZvqAe3jaE6ChShWiQYVrj6l5EazdCxiibYoWR2hkQguZTYrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaQTyNTH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 548EA606A321;
	Tue, 15 Dec 2026 13:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaQTyNTH
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 99F9F1F01564;
	Tue, 15 Dec 2026 13:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341193;
	bh=A6F7DZ5rhKKsoFsjJ0MNH6jnMFdvRCdduOOE90L3qaA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YaQTyNTHEx1/FwRzU/cyJx2vhkTMPJX/GKSnEx8Q5k2HI0ZCMGzehHWcI5iBSf5Q5
	 2jS0qPRg+T+CDlseOOgCoN0RxoK+mYpCyyfLMBF9LFnt8IS4/TFgISAFPJ5hA2xwal
	 +D4jNJdtg6s2/p7VNtVKqpNgS3TpESIaD1TdckjcKKLbBkIj3WySBMo4/V1pXr+0Ne
	 yh4j0TJWOGM9f1p2BbdBIlv+cwXF5QANL2WzCEimmwrUCi5PlpxYhC2YiPkDa1f4ZB
	 CNWG0AknlnqdjmVZMbnAFCBkRD9WbuOps1Vs74rjBfLlLGDLyMfblBS5XQbviVtkx/
	 W+Ifye/XI7TCA==
Date: Tue, 15 Dec 2026 14:26:30 +0100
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
Subject: Re: [PATCH v2 17/22] dt-bindings: crypto: qcom-qce: Document the
 Camano crypto engine
Message-ID: <dgb4zlrpc32jvxorqa7cs3vaefkcwbww23gsn272m3qljifadl@zmhgxr5apcbt>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-17-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-17-05cf157bf454@inferno0230.in>

On Mon, Dec 14, 2026 at 11:06:35AM +0000, Aditya Choudhury wrote:
> Document the crypto engine on the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

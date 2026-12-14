Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237539;
	b=upO9APLIHfK7tION8GHXYBebg4nkzLL9mD77nFMvmrJu1ydzdNWq3P0s14spoPsb/45I
	 wFd5xbu02B5DO5/73IuaSsNQUqUudc//xiPnvcjkcoDpqsTG4adE7xvAjz+wttWvH/pYA
	 PPDZrsUG+ItZ68CC2RtW9G1rGVxdK5THSR/g5KS3I0lXxUSZZTlIsX3mtdqTduKWiQpdp
	 K8CboGjBOr2SQZzW4F6rFQlszyn807XC1VtcBbuuQ6w5PxV3yZuUo4DSkJdp+5XDEhKxk
	 wczpXpNVf65SfJWM/z2y5gX7U3qelb44eJhdGTfwHlHPjZ2AHuIL8Hj1Rl9UPoq+AWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237539;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QZuW4SquKtUlgctjHRg5zmZhifgortYo7SN6nbYlfCY=;
	b=khHAMU5IhBSOEo9FISGfsd8qYcCDXqsWY2ST7ms0SIBtRe+pDiLYzfAZLJ7zOJTXJbv+
	 tv/HEcxkEgGFAcwj3V7kPlSXO1qLgBBrhFWTj7iCC3H1XSYnyVNbsLEFnqSUIScaR9gXM
	 x/IUOLdNBY+rJAtSvxA7UpnIHpOmjBsoVmA+v9piOssUROPFeoznOqWm06tLW4JdXYh4X
	 uB+uv0e4QOKHIohzyP3xC4NVZefEIWxYpgQlaVez2hpGy8WDtIkqk9p5BYz6a+UiJf3ci
	 N2jwuixn8oqb0gTS5TisGJfLgGT+Owuta2wIRDKLAsPOlQnPynL0QYMrwOE60xSndaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O3Glv/4x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2AE29606A31D;
	Mon, 14 Dec 2026 08:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3Glv/4x
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D30F51F00936;
	Mon, 14 Dec 2026 08:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237538;
	bh=QZuW4SquKtUlgctjHRg5zmZhifgortYo7SN6nbYlfCY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O3Glv/4x1gkr+sEIYCCE0S7A6nkvXU2gLTeonNe35hfQ7jA3sk67vnouDwe9XBXl/
	 AMvm67d9k27OIPa5NoGt5ZJo7PmWzWzHXsQ7ah+i1m+vaDrtHuQyE7iRff7uUeV5L3
	 it1bAzVwI6mVCZr736n/D9AH+O/3b9jeeD14xw2QJ9yLCmJI9baEcl0VFwqt7RXnmV
	 sDL9kWQq19OPWKcZvUpdK4dUt3rtmyoAhfXpL/k8QrjZtwLipj58SBkTNlfCrejyK8
	 vZ2/eXAlMmRI85M+Fpxk61xlHpf6xXkFTrtkpEKDqYXAjT10GbM9bgbWhMJGuH+2n1
	 Ga3W4yEJ3CPTw==
Date: Mon, 14 Dec 2026 09:38:55 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: qcom: shikra: Correct QCE node
 configuration
Message-ID: <anul3zi3wpwmwiq7cevez4ws5avgi4axsshijioadtslyg4ywy@5suxuhvgk7ka>
References: <20261120-shikra_qce_fix-v4-0-5249e31394ce@oss.qualcomm.com>
 <20261120-shikra_qce_fix-v4-2-5249e31394ce@oss.qualcomm.com>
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
In-Reply-To: <20261120-shikra_qce_fix-v4-2-5249e31394ce@oss.qualcomm.com>

On Fri, Nov 20, 2026 at 04:59:53PM +0530, Kuldeep Singh wrote:
> Shikra QCE requires an explicit core clock, which is missing from the
> current configuration. Adjust fallback compatible to "qcom,ipq4019-qce"
> and specify core clock to match updated binding description.
> 
> Cryptobam is controlled remotely and its clocks are therefore managed by
> remote crypto subsystem.
> 
> Fixes: 099cd05d200b ("arm64: dts: qcom: shikra: Add ICE, TRNG and QCE nodes")
> Tested-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com> #on shikra device
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

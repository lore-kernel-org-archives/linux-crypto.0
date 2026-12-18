Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622573;
	b=pE88QSdE3xh30dMgBxwUU5ehMwXJC10KRzgbhHOibjGSaN46X836d7QHD3wX/lwM1RT1
	 hHRSeu6i6qQjerkSyZILDhmFsJCHieKcSGaUlUod/3GVkD8G0Rj+Dl0GgK9Bg21cvLSQH
	 ug5r+HF+Ak4okwdPr6C+r43v5tEGS74vWpFgxgZeLIzkctalsJJULOwxSfBcnvwCtocsp
	 edTDclrnz3I0l70V1X5/Va4qiIgF+oHtMfZpY/e1S2WUKqE9WtEN6XnDu86tWvD1iyGOM
	 Q4hqiaIF3PB//bAZRZxCpGqdpmOjRF16hlOxIbWck7Hh1/yiOQomMCEYqJTgoNkKcMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622573;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4PNQecBvhj3R212Z0aNi/xNktaiW4dZm5Zmia1P0uMA=;
	b=ktR8/CdE4SxaDt4xAYSm8FciK7t0RZrXECPwsxN20RguByDpu2CvaSDsUlcWYNvB9Gpp
	 fsYbpJfY7PO4aZS7240L3KBHtzVQuqx/dhGLnTYLZ4T/LZTjFTFB79ewEUNL9mxJPJVcG
	 mmtmm513UyPmhJgmzx2SsGh+2aj0rIoVijktqrT11g2+k6C3jxjzJTsSoerTuyrr1ipUC
	 ugnIdiWul7hn5Vc9zcMAk79IfGpWqysbf2Pa4Mxd8k8qpPC8IszUhr5SArzdY7+RGkVrB
	 5EVNh+rvH7rFZEOVCLxuJMIftmdp4fJnC+am3DS0HGBnjZ7SBfBj9/htNhgzyG4epWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxtjbJrQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A7B66606A32D;
	Fri, 18 Dec 2026 19:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxtjbJrQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B2B611F000D9;
	Fri, 18 Dec 2026 19:36:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622573;
	bh=4PNQecBvhj3R212Z0aNi/xNktaiW4dZm5Zmia1P0uMA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YxtjbJrQPvZnyhOpatqF/rQztLHdJn5nPhwUWwCEaSem1YfcFiYNvO1EC2u/roDrC
	 JTJRxMY52sbW0Y4/vYV6FdIwSXJW2BKun7jZc9thlWaWcK6zpZ9aK+Shd4euE7E2ur
	 6gVPhb5rLVSA1TX4K6Zc2qboHwXeSH8YpJBFPKgc+TdOYgBvoarsjPLrtUuYvUgU0L
	 NipHsQkncXQpQkTI4QbEDWLDfJroGEQY7w5T7xgbhKNhl8hr5TFhxG6mgzo9f7t//C
	 vFUISBASc9TXCHrZZfTPyzoBtq+ysG6ApyiLBB1XNbJyWpm7YGyK73Pgaj0AJhF4nD
	 JTHw25dv+/eqQ==
Date: Fri, 18 Dec 2026 21:36:09 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: Re: [PATCH v5 35/38] docs: trusted-encrypted: Correct the TPMKey
 field descriptions
Message-ID: <ayWLKe5uagme5XP6@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-36-jarkko@kernel.org>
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
In-Reply-To: <20261217235106.2732079-36-jarkko@kernel.org>

On Fri, Dec 18, 2026 at 01:51:03AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> The TPMKey field descriptions swap the public and private areas and omit
> their size fields. Describe the complete TPM2B values, the plaintext limits
> for new and loaded keys and how emptyAuth and blobauth= work.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

I've rewrote most of this and other documentation patches to be more
trimmed and consistent (not yet pushed).

One infrastructural change is renaming tpm2-sessions.c into
tpm2-integrity.c because it has turned into central of software crypto
associated with TPM2.

Br, Jarkko


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563548;
	b=Q3paYtQjleEp/yVE113oOrF3znfTRAx8J4ZaGnt0pjytBku1DeJlKq1/DxHrVkrsVLUw
	 adVpWBQKRZJPf408iRpW8NhnCk6w5BBiDFUncI+OQW2YrG15ciQmlPHCor/7DXfz47PHt
	 kyf4WlIXcCcExNuA+e93AGUxQDmLKZkq46tvNG1kYIPMm9hjjD8fl4Rg76ybDX1K08JrG
	 tlrspboK4fKIbsP3yMqpYhfDYMNHpoX8zfbhX4Sh84Bp9jSFz5v48vlBxuqaWprx+NAs0
	 3XMtPOmfMKBsEd2kfprnzVHD78TSt8fLMUL99tvrBMolUx1F3sWGDp+IMFn0VZCqYag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563548;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dWVRc0Pli45skkgxmaOJv6S3f3U3W1UQoejUHU7/HIs=;
	b=SFTzgJBN4bNDnkuiSgnTN+sNQZiDjhsvwy6aQ+qp0UF0TJpt3OcxixAxrpccAnhsylQC
	 sqLWb4GfWOS3QMHPK1aW2p+IREJJ1/sK/y8quWpkJn9kpVZqmWJzqq/1ZEYGjdnfQQ215
	 hrg04fSRLQUeTKCWTSAnjGs6Cku1KYeeIipGBYrmGGwvPkBi6eERU5zMnvPDL7A26o+cx
	 5jTsd9OBHoYChP/Qht3slaxJX0z7jJbMwdD7+VEfAWjc1AZyVmP3Z2QFuDcfLTV5M2hy3
	 YSME2DO4YwmYK9mUEA0gXsT4/enkVwN/+60HiUxfNZWuPW7zh+oZOVkqBs74bMvGNxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKYpocjx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 58F59606A31D;
	Fri, 18 Dec 2026 03:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKYpocjx
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6B6231F000D9;
	Fri, 18 Dec 2026 03:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797563547;
	bh=dWVRc0Pli45skkgxmaOJv6S3f3U3W1UQoejUHU7/HIs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HKYpocjxqAJ0Aht8ni9sDfxQeOdsfEzuIJT9uaIPvzrzUeMH1iNLUxWu01SCU0xrT
	 tXGQUHqRvvY+U8K05MCgFkc3Wa9fMcMIyI/e/I8wp6GYh6Fz3EbAm+AdA7+vvVeHRz
	 v5mhm/ivRxEyTLGyzUytZnE2cih/1OqHSQvCYbmyz+Yn0aIVKznh1sfOTSnpVUE7BK
	 NFxAPPgwJGcQd+FN2/5qJL+8o6vUQlEWyYsPqi5Ywwy4XzTIYg1yNv4OIrYNvd0tus
	 R4Tljh4FZBDK/+TDNJ9fRJpjvPEVfU60aTXch3LKYdXKzvC5rYr4ky5w/MSQsD5iiM
	 Zhn6VeyHd1MpA==
Date: Fri, 18 Dec 2026 05:12:24 +0200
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
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
Message-ID: <aySkmM5yK6Jt0HHs@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <aySFAiD6byH5-1Zs@kernel.org>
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
In-Reply-To: <aySFAiD6byH5-1Zs@kernel.org>

On Fri, Dec 18, 2026 at 02:57:38AM +0200, Jarkko Sakkinen wrote:
> On Fri, Dec 18, 2026 at 01:50:28AM +0200, Jarkko Sakkinen wrote:
> > ...
> 
> Mind the few minor Sashiko issues, I think this is the first version I
> can fully stand behind.
> 
> And it also pushes forward lockdown-hibernate progress.

Sashiko issues were easy to sort out.

I also s/tpm2_sessions_init/tpm2_integrity_init/ as after these changes
that fits taxonomically better.

Finally, to help with QA of features like this I brought back a feature
to tpm2sh that I removed year ago because the core tpm2-protocol crate
was too immature then.

Taking the benefit of tpm2-protocols complex zerocopy pointer types for
the on-wire data, the upcoming tpm2sh version can:

	tpm2sh serve --vtpm <path to persistent storage>

I also made the interface compatible with QEMU's wirings used normally
for swtpm. This can be equally used as TPM emulator in kernel testing.

As of now, I would recommend swtpm tho because this is still a new and
immature feature.  Not yet available but ought to be soon...

Br, Jarkko

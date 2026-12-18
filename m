Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599913;
	b=yVv5Z4/ZRPwvScPSkLQFY0xLbJqrFno7gxw59voz4oeAE6S60cDMuTS6wPTxbShq/ibj
	 hxKXAD0b4d9xeN/EIoVKjiSie67Pd3ybOASMh9PkPLA1NaL+uWchZxbqTBy55IHXYWoK3
	 Yg6HEBjjeewqrW3RvsAsf9BYS2nNCWqZlPW7yju2B2onaLtPx2kccnZNXcJhQD2Ptqq5N
	 B/C02Uq4Y6P0U5V8kxbJnyECxJRRKvnL0ybpShOf+bylr3Zd7aFdEEVcftRkXFu+Nc3tx
	 QPJAPgltWDcDlXmkwNgLMUpfgzspwywFf5fE8+MXXTcAg6meTxr8NJp7Pil72tzVTMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XqpH9mFi/cLA8jP/VK05knx7YS89XY/xEkXNQa2JKhc=;
	b=KJeuGYARYLwHllS5g0DPmIiTFe9yI4EaH0PFIvReuYBzO9HgfRNRpH2nMp3ghgRXZ3Bc
	 kWMjhRI1IwHd1gpcjWiS7tuao+BCBjUUR9hkPC4YDIGoJP+EiWjXnTjNnjhYpJyfc/ccJ
	 Pwkg87icAW/fnMBQlEfVABjIqBizeONsrtIq8tQG5DuaRr4kPbMcfQAqKwFzUxTqnzavQ
	 TxtWWmZtm6nh5Mnp/nHEgGKb0bDy7RgkZb+T1Uj1jDsiVXrXS2UH5uD3xa65ofj1ZGPJW
	 irhIxboCJcjCPZCa41HBiqLqgHxTr4pzKPRUd3vzzIbSwViGXqYc3OdYmupM1RYZZOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgeLtTWx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B2ED5606A32E;
	Fri, 18 Dec 2026 13:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgeLtTWx
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 973931F000DD;
	Fri, 18 Dec 2026 13:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599913;
	bh=XqpH9mFi/cLA8jP/VK05knx7YS89XY/xEkXNQa2JKhc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LgeLtTWx4DUd7fSHDysNdbVT9dMQwdnWCfiJzBI0voViR1dMxPAMQViUV35a7d7j+
	 3Xz3pBQwnU2dv+K70Ko96GcbeNY9ddh/7ZIyo7Rc+Hb1fFSMMDScXEs+Gf+xY+MYv0
	 5vySCgXU/JGXq27pyPM/1Ctx1ey4ONA+J9N7Y/bXznytAWinEienCTFA4Mfv9DNFJW
	 LvlXMQbhDxMSlkJHupthRpydfOlLHtyfepfri4o+l6s0ygRj7JsZsAAvvnRnKkd1SB
	 hF5rd+Y2LuZFXfPyH+yIOjT7+K2rG45jVveBBgfUbtjBft11YZWjBuTUNKoKTzMMKD
	 R2Fn6UqkUAgaA==
Date: Fri, 18 Dec 2026 15:18:29 +0200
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Chris Fenner <cfenn@google.com>
Subject: Re: [PATCH v5 26/38] tpm2-sessions: Select the bus protection
 hierarchy and hash at boot
Message-ID: <ayUypXtKmjeZ1C4k@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-27-jarkko@kernel.org>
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
In-Reply-To: <20261217235106.2732079-27-jarkko@kernel.org>

On Fri, Dec 18, 2026 at 01:50:54AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> Bus protection always uses a SHA-256 primary in the NULL hierarchy.
> Make it opt-in and select the salting primary and HMAC hash at boot:
> 
>   tpm.integrity_hierarchy=owner tpm.integrity_hash=sha384
> 
> Default to off and SHA-256. Check the returned public area against the
> requested template and require the same Name on recovery. Export the
> Name as integrity_name and retain null_name for the NULL hierarchy.
> Keep H-2 storage parents independent of these settings.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

This aligns pretty well I claimed that I'd do with this (only now
checked back) feature [1]. Any possible functional user space for fixing
up the integrity part was just somewhat lacking so it took time...

Note that the low amount of total complexity increase (800-900 lines
on top of mainline) was non-destructive and corrective approach i.e.,
also all the work done then was also or the benefit of this feature
overall.

[1 https://lore.kernel.org/linux-integrity/aJ8iNLwlf4PAC0h1@kernel.org/

Br, Jarkko

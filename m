Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014056;
	b=d7c/orxQQ9OVmaZZi6UQxWuuIaWHaq4IgHmhPYFiKuXvkWEUZJLKIjrxnaszuVFaiPVK
	 JuqxC+WezIkh1ZFGUD68z1EU0mbOw6u5FIayZQalguD94E0KI0mgvhBqp8/bUiL0xHyJN
	 zGy9IuIuBpRnhN9MFqOSZiS2PPdGcgGECleREZdchQsXU6GEZJbrPmiAzF8qEqegTHthV
	 2i+E8qh+fbkBe8BLA1blsiPjPJIDr4KV1hm2mHDPbkxkF6oUGu7tjvRULwQEXuRDwhM3V
	 R/KtoLl7lxsb6K0sIW+MSyfi2G3Hb3vDJF5XrVQ1nsYq9WLWkKI3iCzXZdHI03799Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014056;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bHzuXQ/JVjJoYgEEVFJHj6qKIUzbRPl9dJXNt1WFqmA=;
	b=Q67gLDOogdwQptLMZuphnuAseHKyavy+uYxEIUGNjwuAFHLFh98NDTCQe/YZzeZevjOv
	 bj/pzHfZ4Kxc6wI9k81MSh1QXkCQELUZo0F9zI0aD8JzfaSRFo/tSGA17lVoZ994wRo0e
	 Qz3USW7AeC4IyYtQPopmw4ui39I7adZ2YdGbpuOfyC4cKIUZyEnckMWXMq260dCt3OAtY
	 mIxS5R3V19aF60vXDjq+rV+2zis6Zx1n6UQeyDsl7xL1Xc7dnr5+7Ov/xXkEBNx17FWIR
	 Q0hKSpPryQUefzT9h9dPBH7fwGKCs4amGyK2j3locFWmYt7HpOCGoQIwGHMDax8Z3WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDcYI9gA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B0F83606A31A;
	Fri, 11 Dec 2026 18:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDcYI9gA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B1ECE1F01562;
	Fri, 11 Dec 2026 18:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014056;
	bh=bHzuXQ/JVjJoYgEEVFJHj6qKIUzbRPl9dJXNt1WFqmA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WDcYI9gAiXP7oRVcq3zcGzCr9zjwALFrHtJT4NkPBcfu/9t6jxSJjYMBf1sO3W42V
	 rkNf2Cmls8rUzl6VwLMQ8JRtF8N+sAn8+c3PY0H0INF5QcLhEHUHmeMewACrf2hwyJ
	 F6qRkwxkYik6lgeptKkRH8UpFH3k+4fkfTwv3e2UYB9ucBmr5lOCDe5ajb/PVU0MFt
	 /R7AbuQoipHOmL3/EMzdXCrflA9asgy+sGgw2R25pk6jhtup3WGAOBxqQXisQIfETU
	 SKqmJlrK4SoVvP7qDR3CwiQMKnkW3mGSgNWpTBc9fQe6J4Mw5CuszyuivngDJpv3lP
	 Y0/IjeDiJ6CdQ==
Date: Fri, 11 Dec 2026 20:30:41 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH] KEYS: keyctl: Decouple public key operations
Message-ID: <axxBUapqAnwZnfp7@kernel.org>
References: <20261211181216.963169-1-jarkko@kernel.org>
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
In-Reply-To: <20261211181216.963169-1-jarkko@kernel.org>

On Fri, Dec 11, 2026 at 08:12:16PM +0200, Jarkko Sakkinen wrote:
> Turris Omnia routers can have an ECDSA-P256 key burned into MCU's flash.
> The private key has been by the physical construction made  unreadable by
> the CPU. The board provides operations for signing and public key retrieval
> through I2C bus, which are in turn enabled by Turris Omnia MCU driver to be
> keyctl accessible.
> 
> Asymmetric keys and Turris Omnia MCU driver have kconfig-tie only for the
> sake of providing keyctl pkey operations but have otherwise very little to
> do with each other. Therefore, it makes sense cut this tie with a kconfig
> flag, to which both subsystems can then depend on.
> 
> Introduce a hidden kconfig flag CONFIG_KEYCTL_PKEY controlling the
> inclusion of public key operations:
> 
> 	-obj-$(CONFIG_ASYMMETRIC_KEY_TYPE) += keyctl_pkey.o
> 	+obj-$(CONFIG_KEYCTL_PKEY) += keyctl_pkey.o
> 
> Introduce also a kconfig flag CONFIG_ASYMMETRIC_KEY_PKEY, which gates
> keyctl pkey operations from asymmetric keys, and is off-by-default.
> 
> On the other side, CONFIG_TURRIS_SIGNING_KEY selects CONFIG_KEYCTL_KEY
> i.e., it'll be on-by-default.

The previous explanation was quite bad to do any cross-checking. I hope
this makes it clear how kconfig behaves after applying this patch.

The risk of inclusion is lowered by the fact that I've already sent my v7.5
[1] pull request. Thus, this would be at earliest v7.6 change, and there is
a chance to affect the final behavior for the full release cycle, if there
is anything.

Before switching gears to TPMKey policy blob, I think it makes sense to
also replace TCG_TPM_HMAC with a kernel-command line select because this
functionality must be made easily reachable by QA, while being harmless
when it is not select during the boot time. It can by-default-off.

That helps with the goal of preparing kernel for lockdown hibernate,
attestation driver and TPMKey policies because they likely have at
least some intersection points with the pre-existing TPM2 session
code.

[1] https://lore.kernel.org/keyrings/axoI7TZWv5_FeiV2@kernel.org/T/#u

Br, Jarkko

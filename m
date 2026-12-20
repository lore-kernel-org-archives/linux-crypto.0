Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742692;
	b=01JSoJkEt4xSd2VUQOZfZIAbELxJ4bfOMTmTxLVfDkPkvuamA9xi5igqcX39MoMvUEff
	 eivNw50bqbqEtEgIVJAm6YdTtVulQDMe1hF+y28sY+7tJpB4h3ODX2XYx2aZW1Yfd4hRk
	 3fbgs1vpXbvMr5uoq1KjTPpq/Fefbf0F7pZEdiM3g5MI/Vq8pjNsvgdRX9MYJuq5xRMGb
	 JTHEEu2UZTUwAUPcSQHvozYGsQHjCQgUAnzOQBkgZSn8LKrvqDROGjNCbQoyrEbNP7RWN
	 S+Vh2heGqUhnUT/7FeXKw55w6ZXhpzS+AsMO2SGJnuhdAbwqJ/w60+gvARUNQbnbheQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742692;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LhqI9F3xIBMwShaban1pfLb02E11cSHCbk11w7NthkM=;
	b=34ZEmrPEjLliIrhb9tNES0MqYY7mIkBi69+HLJPzVejG6iFtH8+L8APaqVAfMc5a2nJz
	 /S5cLykoZuHhZvRj20yWHL9r+1fgTX+vcgV6+glrkunjRH7w3nQIR0AvnW5eeJp5koO7o
	 /WRgNmmDyTYVyTXZXe7aJ1ur+9IcmuwVv8vWKjfZh4EWrlH2CFTpk9NHrTq3ekiWG+Swf
	 bsBtaOVgpgT8L65yBjm8fxhcX+6MjZnjEBn0hwOimiQCwHQKdFHaKJlrtaUkiVJ1zdIgp
	 6AslkdjM9AHEXEP5Fs7M4qVs1oYsklKd7mH9OxldK3V8+V6ayBdcGnlLHo+xYnnGUyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nocjx8uR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 68AF4606A31A;
	Sun, 20 Dec 2026 04:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nocjx8uR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5F4C01F000D9;
	Sun, 20 Dec 2026 04:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797742691;
	bh=LhqI9F3xIBMwShaban1pfLb02E11cSHCbk11w7NthkM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nocjx8uR3doUB7krUpBY1sUevx1vhA59w1jy31PDyt74Jbo/xC0KC/9OJ4LrjaGBQ
	 xBtAG42wgKmGY8tWf2+GaHt889tyiCzXkbCtcq4f28Dtp5/8m5SwRpQTF+nWV7EPwD
	 xdeGQxgRKmVJ76DNHafMq0Se8EpGHc7TgVAiZI1JfIgzJb6PtpMJgS/twkT+GTCPvr
	 3k/VPCBjjFJ+jm/DJUDs6kpCoOeU9KedVgXFezhwHzRzyHVWm1oQppHUzN/ARgNad2
	 2LUolqt3aPZ6XXrpeugmET9gcT7uY2FMsTzjycs8s2RBd7ndUvTIoS2btFiblVJV0g
	 Y+/5kK4iWgRpw==
Date: Sun, 20 Dec 2026 06:58:08 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: Re: [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
Message-ID: <aydgYG9Q521D5LIU@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <aydH7m7mDJB3tE1J@kernel.org>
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
In-Reply-To: <aydH7m7mDJB3tE1J@kernel.org>

On Sun, Dec 20, 2026 at 05:13:54AM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 20, 2026 at 04:37:23AM +0200, Jarkko Sakkinen wrote:
> > ...
> 
> I'll address all the remaining Sashiko issues quickly.
> 
> 1. Should tpm2_read_public() be declared inside the CONFIG_TCG_TPM2_HMAC
>    block with a matching static inline stub?
> 
> Yes.
> 
> 2. Is the commit message in "tpm2-sessions: Drop TPM2_NAME_SIZE"
>    accurate about updating struct tpm2_auth?
> 
> No.
> 
> This version is good to go.

There's now 24 patches left in [1] ATM. The number will more likely
decrease than increase while the patch set is on a review break.

[1] https://lore.kernel.org/keyrings/20261217235106.2732079-1-jarkko@kernel.org/

Br, Jarkko

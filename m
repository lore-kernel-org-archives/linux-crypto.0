Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115291;
	b=5FBZBqXeLN1ffgkJlPotRlgARXbtPXjkkAzlvaNOxt1JMisQ8uN/RF6qI+ZTHLLKp0TO
	 yF1aBffqwULLGpJAcEbmlpVpDC7mJnSGlKGEXhJHCEpd16EdRIzPSBJ23c/UhIeeNun5u
	 uL1s9hRuiMfLaVqc43iRtICgxXe5/1vIy46JThabxpjMgJGp7dDAG2ze4HB4ZvJxrp7aa
	 bvKM3xgyeF+PZfO1J38itDC/W+fNHlE/1cjzlCPqgsx+grXwFpKn0atuQcTFZTCfy6FQa
	 UDbI9BA7ZieXMqV0vR8PgPCyNlRwNbHIlegJOYkyKDGNForrKfRzKMukO/R9+Wc2QZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=rPbnLHaeqi1NAYMsOqfOS6TCLBKiP8RPm76LkZ8VqcxlDQeuRxTV/rsK2r2tdxcSd0qS
	 nWRkaJisRFLabOkIUVvRSIMKR+l8mo58A1obJHbFeohzGNO/7cs6oPUryaGZUPt/uV1nu
	 zoMt4fFw/6ROy+L41HlFsXetTphUWAYib3jAIq/dEq+R8pJnllHMHFYull3vPiOvAG6nh
	 1mbsOEefDc3vTmNIbTCOXTbeRXsuBB50XcXsQeaJCPlYXqmLFp/FPedlSyfR3CFDSIfYb
	 tpfgQJys4ZgXCVtzFh/UCYmN1b/xj4eAj89o9kcq066/jfC3ZpGJW0WIauQ8Mg2604g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuvS194F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B163A606A329;
	Tue,  1 Dec 2026 08:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuvS194F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B6E1F00893;
	Tue,  1 Dec 2026 08:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115291;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WuvS194FmC4SVqqhjlNbfSKzi26S7/SjWzRl02lNbVPzQo3Az+DugrFhnh6DrlqPJ
	 b5PqCf3+WS7nPd2AwYDDXh8SsDECMoK7NrNAuMMhZ4qnnNuS/ITM338l4zLHPhU8QC
	 HXdkcpTJgdU+EQUrsKM7Xo8xDv5guPSbYMhsbNFlq/cxQ0LlzN1aNkzKIJJrwcY/xA
	 TSqaGo2t+f1LuMQifkaIXZaTr8aiN2oEqbCIvEi62wJSfOFpltoFdjL6Mosgv1nRDp
	 tFpcjCSGOKGdAOL0fuEGzu0W1QM4M86Nn55x7pcdlqDfUtiFs/YrH5ZJDvT6q+QTka
	 MxcBA/hifpIjw==
From: netdev-bot+sinfo@kernel.org
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 Davidlohr Bueso <dave@stgolabs.net>, Michal Hocko <mhocko@suse.com>,
 Baoquan He <bhe@redhat.com>, Alexander Potapenko <glider@google.com>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Marco Elver <elver@google.com>,
 Michal Hocko <mhocko@kernel.org>,
 Linux Crypto Mailing List <linux-crypto@vger.kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Thomas Graf <tgraf@suug.ch>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 maple-tree@lists.infradead.org, Lorenzo Stoakes <ljs@kernel.org>,
 Chris Mason <mason@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Andrew Ballance <andrewjballance@gmail.com>, stable@vger.kernel.org,
 "David Hildenbrand (Arm)" <david@kernel.org>, Jordan Rife <jordan@jrife.io>,
 Martin KaFai Lau <martin.lau@kernel.org>
Subject: 
 Re: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin lock
Date: Tue, 01 Dec 2026 08:54:49 +0000
Message-ID: <179611528924.3305.7865859927988530147@kernel.org>
In-Reply-To: <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
References: <auaFhOa5EBz4gJwK@gondor.apana.org.au>
 <xdzcyoou73blpfdlgy47i2ktrcsffnclerzojpgrxphid54gjc@nicdcvzqx447>
 <auqtTjXhD8is-y9f@gondor.apana.org.au>
 <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au>
 <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au> <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au> <auzOjphJ8DWpXwUy@milan>
 <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

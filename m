Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768189;
	b=ZO5fnhNVwx3vL0kxsOIm+KQavCzBRydbJDig8sRDUpLc9VSbakJoCb5O0wej5TAtx4so
	 95OUxjtKEX2qijkU5maJ6HV41aFPlawroQBhHlXnQVHw5TJ9f4/st6nTwn4ogm9aU6+uA
	 /x2qVxlDyYmERYeZly75vnyp4bWcPSL5XhksT0CrO4WRPW3DuF/5r7Hnzhai5r0Y9r/63
	 tw35m9Y0Bq+FxhxZ0y1aOMgpnxnJJQL0RAuvBucsgVNNy9pt7aaCs5W9t8vqb4HVMCMm6
	 HFDC77GjZo9t010dQDiu/JFYmS4fYH78ikWBQCN8eW0pN2yYOYwgw+UL0/suPQ2YfNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768189;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=MA/RLWH06U8mJsA4jFdwSxEmpkAHFaVfLs5aJDNydX8=;
	b=rDjFzbVxKQAXWciDxYDMbWAC2msgpvwLA+Jtvl7BjVLsIM5xtXUjCp0l64fcTYJY2AjR
	 V3tg1MIiAPViJMBeWQs/WtVYNk8ed0BDBPE6iIGSlFgiXRm2HLZP6j+1z7u1gb/x7Qglf
	 6/IxswDW6fVOnrFoMQPirHQMvm0/ngEaOCGzBaBrhlfzbJGTgq3wEdGOSV8Jw3oA7++am
	 gnqMOMefeMn6VGwvtZ5zdxUIrYOXvdgYep8+3Z4WHKfZBVcq1G6ZZNf5D2ISwsOooXMsz
	 pz32abvfCBRWY+ck6CL62jWiazYpeQzPMw3uB3M+5A7XAxRl+mF8EECkKWfYvqsuC4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b="QTS/I6Tj";
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4BC606A31A;
	Sun, 20 Dec 2026 12:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C4BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=QTS/I6Tj
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6832C1D83502;
	Sun, 20 Dec 2026 13:02:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1797768179; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=MA/RLWH06U8mJsA4jFdwSxEmpkAHFaVfLs5aJDNydX8=;
	b=QTS/I6TjmuR7NxoQdZFyuvNcONk1XEqnwHnNe4uyjaKhzNpgBuq4fWgij8gO9//7aRAj1b
	TeThwLf9P0RxtyC9pMf6KaGt/UJDvgESnXyj+NIG6WTmYoYiq6EOvsx+6MgzAQQmxiAevk
	oFdubXxB5Vc9tvKLDZc0N1/SyQcpbA+sYeY9NU9m8f4BIkZsz1RIJ+h83NDJWf2IU/jP9F
	tAa/ULI4Rsfoq6+dzEb366W5mIA8/GZNfs6pETFDkCvu4dTFeqVwpYyyKNNWj5BZzyrfx7
	AiQQ4vyGHbC8r3TYk1rljU/Te3gc6UhHmL4XBzfnNDsWDeOm+AMbA5MFUopJiA==
From: Michael Auer <mick@yoxcu.de>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	"David S. Miller" <davem@davemloft.net>,
	Maximilian Stahlberg <maximilian.stahlberg@uni-bremen.de>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH 0/2] X.509: Accept a certificate with an empty subject
Date: Sun, 20 Dec 2026 13:02:37 +0100
Message-ID: <20261220120240.2485763-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261112074246.99421-1-laveeshb@laveeshbansal.com>
References: <20261112074246.99421-1-laveeshb@laveeshbansal.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

I hit the same problem with another eduroam RADIUS server (LRZ, Munich).
Its leaf has an empty subject, the identity only in a critical
subjectAltName, and an ECDSA P-384 key. add_key("asymmetric") returned
EBADMSG, so iwd 3.12 could not verify the server chain and PEAP failed
with a bad_certificate alert.

I backported patch 1 to a 7.1-rc1 based kernel on a OnePlus 6 (sdm845).
With it the leaf parses and links into a keyring restricted with
key_or_keyring:<CA>:chain, and iwd now completes PEAP on that network,
also on autoconnect. The ECDSA P-384 leaf is a case the new KUnit test
does not cover.

Patch 2 passes 4/4 under UML on top of mainline, and x509_empty_subject
fails with -EBADMSG when patch 1 is reverted.

Tested-by: Michael Auer <mick@yoxcu.de>

I used an AI coding assistant (Claude Code) to prepare the backport and
run the tests. The PEAP result is from my phone on the real network.

Thanks,
Michael

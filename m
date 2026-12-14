Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224768;
	b=VlXNyDsRyZMaZfrYFoSysYve3iPgksiTflQDgkJM2lXWSVDTOjLkcGwxSN/KWwbNn1aw
	 yPpqoUYKWXOmxJzl9s9C9Y1Mt/fBtvfesUPjO1iIPP9ki5ERT6KpxG8hLd4JUH43N7cLF
	 JpsduMWXYGfZrB5VbupvSNNgQBHaG7K/DT1A2BBVAp6515pTDcr72sQ94DY4KIqOPBOZ5
	 ZQllqRnuisd6seQko2LR5BMDTcvaK0EZJvxucmqQCjPLlpTM25xJ3LCfBRQ67vjpDkKhC
	 SKQ82H3dtofu61PryzNdiuWgP+g08KoNTV+Xdx1/p4bB8WuX6K5jRi5hgLomnfvwVEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224768;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=kr3Tud2w8eB1mYhg+6j3l7VAhHFOkDPrNahbI4f3J+E=;
	b=IPSOanL5gmqF8inf2tVLjv4wfJQsOUuJ6R/qa4h2q08eZDvyHRRNMv2u0Tm9oj0hOEGx
	 EhHupkYOYSGx0pi+M+duonIWpK936yX2BZ6dRZBbkKvHuFacg3utP1pXC0XaxiJBEhItK
	 O+wdWN6FQzjjPPPhycZOJG3mSPLvIzvkPfmitWMtvQ+GEfSmjJVrFc2Tjak8b5y/IAsme
	 Z04BgWk3ZmlQ8F0BUreeeaJ7BML1M2aHN/Zo7E22rS+ZHUXJzcyR1bnEVjYCBtLogXPG0
	 q7Ggo/41UqCgdyiX2QRuhJd6ot90r9bquaNjsTdArCHZX9DvQXv6d0SDhkuhfCmsHFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AGK/P6AO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F2E60A2633;
	Mon, 14 Dec 2026 05:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGK/P6AO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224767;
	b=jYB9TUHQ7RL6JKlF7TmqCBzESlm0CMrUHl7v+TvJIFC5R3Qpp11yC3p718hpoDJb3pNT
	 j+TPRBipQCipixQAesBN4dbhXZVz84l2qCTDXGWaXH4Go8PqXU/MA8YB/BhfatkFclBv1
	 gIQZUG3ry5NQN9u1yv5INoiqfazfy8KXjbwIMjY/U3Ma0ppoq+NuZK5lfG48kY0sDTeDu
	 692EWO2QkGACJJ5D7ly0ils+7YlDUo+Z89kcsO0WT43xU6ob4YR0EkKz1oXm2Q3pm1Xtx
	 ehingfEsY32Fc+n7SCkTykzWtao2dXSIQ18Qzkh2xa98hhbkLS2xeab/p3dKDtz/0UQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224767;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kr3Tud2w8eB1mYhg+6j3l7VAhHFOkDPrNahbI4f3J+E=;
	b=Wl1Ts44kRO+lTupzBMO6zyjHfsPw/g4T4DSPduCO8+Qo87U2yfVqqCzjd/NriKTdDrm3
	 txKaCVrAhE37Uo/mc/SUFZiDPLtTe/O5oS/eoJPTYOEgdUKaMETDT1DQ340AsdUryVLFH
	 DB/ExXNaQyq/FB8zNmbXERY4A9AxZhoJNl7r5S/caAugQaxjBojMG/bV7EUGQTp8aNFly
	 lGk8308tFKsyu++bxJdHT+3DIhTcRXs/CE/fr2nmuF2XVzXgFoRSO5azkOJYgaV+QuiSh
	 N4m+ELtbvqLUJT2Kijoe+a1E2kX+ulXw/y/XuuVcdCA8qgmYAzIh01muXTLDwEKJJLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FDD11F01D7F;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224767;
	bh=kr3Tud2w8eB1mYhg+6j3l7VAhHFOkDPrNahbI4f3J+E=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=AGK/P6AO3poWRcPhp4w8psjHG+eAgvjNx4+VkXLB8CStR+QH3TXU0nH4eaCYq9Z6e
	 Nokwqe7wwOKUQvpd5aH1trmH5eRUHCZdFJpX1+z47ye0Y59qwjAGIIDEzUlmtSh0bN
	 1eEeRVZazthNxTLuePGRXPXKaPee4o7IH7QLtRgaw5azkqoKf4h9NsHt1X5BP9sIZQ
	 QP37uTlvjf9kglizu5kwVwKXheGZeak9Vi+1kUmyRpKDXx1F/0f8o+m1/IISJdn0yY
	 0vL6KBjCxv6nDkk81eh9KLb4B07JwWGN0/gBzkYcW9srN7s6SWdHSvRMgLRWrze6U6
	 0qtc19YjhKLTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 18ADC53945;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH v4 0/3] hwrng: Add Cortina Systems CS7542 TRNG support
Date: Mon, 14 Dec 2026 08:06:03 +0300
Message-Id: <20261214-b4-cs7542-trng-v4-0-c713bc231b9d@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNQQ6CMBQE0KuYrq3p/61IXXkP44KWD9QImBYJx
 nB3C5pINC4nmTfzYIG8o8D2qwfz1Lvg2iYGtV4xW2VNSdzlMTMUmACg5EZxG3ZbhbzzTckhA6M
 LsLnUyCK6eircMA8eT68cbuZMtptWpkblQtf6+/zYw9T7O94DF1xjrovCEm0lHMo6c5eNbWs2j
 fe45OqHY+QCNGq5M0oZ+ubyw1Ho2Q7D28po42WapkQJ5WJpx3F8Ah08v6M5AQAA
X-Change-ID: 20261123-b4-cs7542-trng-1a1b9f1cd392
To: Olivia Mackall <olivia@selenic.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224764; l=2112;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=hJwmsYJO1JKIFRJMjOECQZ+ryKBDFKAaX5qo+ne03kk=;
 b=TxFr9+gfa077HOo1GtDB3k8VdMZM8lhwN/C92F9pbMSopEdmh+UKxXU/WMAhzL9n45w4JrZu/
 BVJRBRPQGILDSZRrTdR80NjTftcVzcNn7hlbYpL+0XK7Su6YI7Vx7Qe
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

This series adds the binding and driver for the hardware random
number generator on the Cortina CS7542 A1. The series applies independently
of the CS75xx platform and clock patches. The board DT must provide
a phandle to the global syscon for the driver to probe.

Changes since v3
- Finish any outstanding GEN_NEW before requesting a reseed.
- Keep an unfinished reseed pending for the next operation.
- Sleep between polls on blocking reads. For nonblocking reads,
  check the status once and retain the request if it is still busy.
- Move the MAINTAINERS entry under Cortina Systems to avoid a
  conflict with the new ARM platform entry.
- Add module authorship and rebase on v7.4-rc7.

I built the ARM driver on v7.4-rc7. On an earlier build I tested 64
transitions from a busy GEN_NEW request through initialization to
subsequent reads on the Almond+. I also read from /dev/hwrng.
The reseed timeout was tested with a register model.

I tested this driver in a v7.4-rc6 RAM boot on the Almond+ with the
local board DT. In 64 iterations, a nonblocking read of /dev/hwrng
returned EAGAIN and the following blocking read returned all 64
requested bytes. This exercise covered the userspace read path.

OpenAI Codex assisted with the changes and tests.

Previous revision: https://lore.kernel.org/all/20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com/

---
Fil Dunsky (3):
      dt-bindings: rng: Add Cortina Systems CS7542 TRNG
      hwrng: Add Cortina Systems CS7542 TRNG driver
      MAINTAINERS: Add Cortina Systems CS7542 TRNG support

 .../bindings/rng/cortina,cs7542-trng.yaml          |  43 +++++
 MAINTAINERS                                        |   7 +
 drivers/char/hw_random/Kconfig                     |  11 ++
 drivers/char/hw_random/Makefile                    |   1 +
 drivers/char/hw_random/cs75xx-trng.c               | 200 +++++++++++++++++++++
 5 files changed, 262 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261123-b4-cs7542-trng-1a1b9f1cd392

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>



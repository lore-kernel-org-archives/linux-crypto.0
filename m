Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551549;
	b=2DGW22DVqJaZAbAi2/rKyTVgsjNwDdqLi5Q3Y8Lmc3cmilZbT0Ui6IsGamiU+rAtvmYR
	 TT/Gexr/w1Do4OiQWAh5ktDUV5NkbIaQUN0YOnMLiHtLW4d67V/Xz1kxWLAST6HG2ZssM
	 ND3l+oePO1HioEHn/LpBcJyvpiF2Dom+Gzxq/o5iSNDVXcb8u9X8JdBbOekY+kOMtEUBP
	 jP5W3Tv5rwkDsMON1OtQio6iaqjBeeH1KNVszF3Mb6Ka7lgUCX//ltK1xy0x6OrkelIIX
	 ULu2xpOBifZtLHTr82mJvFxv5CpwdZSBJbILg24MV/stNdljjHfQi1cErlI+aNYLc9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kimBFdqwVUtnNdu0qNmX0pSLi5igEQ+QuiY8XLuWh4k=;
	b=xPHnLBrBx8z2MOPvEhpH2gMN7n74uvVuvoduv2eQcsdI9hNP74JPQeoLY3EiJqpREKBm
	 QIKelWcmbE4tF1ghsOIqvBqRN1ercLmgpE+DBaRLHwzlxceW8SIAMizW3SbWphapxzR39
	 GhRGNUUHbQd07tXRrPSoMNftC4dWNQm3yWuMXLNfQ5R7ONNRHHM/tQhnNMdgWr6RjBsd2
	 lh9mRBm87CTg5R4QC7wTf0vEcKrLsNJZ+dHkCxo0+k0Sj7ggWas8rlAYq8zLwyX4LkaBb
	 ibxcPePnhyCeonW5P5XqENCWqJAOVJ6dtA+7gCEbeaKcPOvXW/YMue9Lgx2IS5H+PDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+impxWN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 88772606A32C;
	Thu, 17 Dec 2026 23:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+impxWN
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 731701F008B3;
	Thu, 17 Dec 2026 23:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551549;
	bh=kimBFdqwVUtnNdu0qNmX0pSLi5igEQ+QuiY8XLuWh4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J+impxWNtZj4HZCqKAzlIsRi5csjg/lUUQ9hpfpfr2cf+IfDfz5RmjtNZRpHo7hVx
	 icM5cZkFto/92CxmZGAuoS+wQoZyFDr1Wz3YnkFfkuqaVjwRW4/wIUKTjaK0MiwMS7
	 reJFewyHfWvDlmIlSz3GhdPIteir5x4l+PQMKdsiH8YRQR/7+x8EtSeQpU15dZVylC
	 HiSnYppgJs5aSoUS2TA8L42hupv6RbtljORHziLDEizTH6pN03lX38s7MLEfOQ57dC
	 XTJzcEV/AvudqR+iS2loZAWkGGK4I4vJ4P1c1v4T3MRCBD2WK0xKF1M9VRnLIc+s+9
	 cUZD15LUqMSsA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v5 19/38] MAINTAINERS: Add an entry for the TCG headers
Date: Fri, 18 Dec 2026 01:50:47 +0200
Message-ID: <20261217235106.2732079-20-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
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

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The TCG algorithm identifiers and hash helpers are shared by the TPM
driver and trusted keys. List Jarkko Sakkinen, Jason Gunthorpe and James
Bottomley as maintainers and keep the headers in the linux-tpmdd tree.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 MAINTAINERS | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f0a130a7472e..0f9839802ae1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27853,6 +27853,16 @@ L:	linux-media@vger.kernel.org
 S:	Odd Fixes
 F:	drivers/media/dvb-frontends/tc90522*
 
+TCG ALGORITHM IDENTIFIERS AND HASH HELPERS
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+M:	Jason Gunthorpe <jgg@ziepe.ca>
+M:	James Bottomley <James.Bottomley@HansenPartnership.com>
+L:	linux-integrity@vger.kernel.org
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
+F:	include/linux/tcg.h
+F:	include/linux/tcg_hash.h
+
 TCP LOW PRIORITY MODULE
 M:	"Wong Hoi Sing, Edison" <hswong3i@gmail.com>
 M:	"Hung Hing Lun, Mike" <hlhung3i@gmail.com>
@@ -28941,8 +28951,6 @@ Q:	https://patchwork.kernel.org/project/linux-integrity/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
 F:	Documentation/devicetree/bindings/tpm/
 F:	drivers/char/tpm/
-F:	include/linux/tcg.h
-F:	include/linux/tcg_hash.h
 F:	include/linux/tpm*.h
 F:	include/uapi/linux/vtpm_proxy.h
 F:	tools/testing/selftests/tpm2/
-- 
2.47.3


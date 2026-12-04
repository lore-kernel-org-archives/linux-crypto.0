Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423863;
	b=T+ewKfuicE2PRLglNdfQPFsdhk2q2P2HdXh+UB6UHjUTZCx0oYxN4bToGhodd06x7J9d
	 U40bQFX56KEOUpAcnIIRBjysPmK4awlmiqtGcKEcyPbt10d9pivUb/plmtUOkcYXp8w57
	 xcgmJTRl0HhBQ/wtwk6aTIQyE6rTa6HWViV2A3VfSkizJibo/szRBSH6O2TNayuRzBS3a
	 Cc6b3iHcW7g9LyWB0SMZETQXrLEwmHaXeJeM0WkZEfY0b2i4m32II8MmfroOlY0wdpXHV
	 UJXl9llkb8MqiYXyHZg6hl3nRQCVFsWIUPLp0M+KzavwXhHo6IWaC89A8QZqx872IKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423863;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=VkIsOxkXWl4VdLbp7DHHtxPHLmxUuBK0EofKJpfW9WY=;
	b=aJt1xxOzImiQy4afVUc9L+jq4yhuKb/lmu5YckfAJLB+LFndbnQIBOGTaHGC7+jgAtTZ
	 qWcGGzGXtAAmG29XpWfBXBKZ3XecbR8QxHO7KLhU9fJZJ0jZAzs8yEpwKrveo9I2hBQ2T
	 TRjmnIcdVpaVWQa5Y3D5cJbYAQ698T8z22sYdT+Lgvvym+y0upcBYrzxzDslJTAv8jQeL
	 areD9G8IVZcgkdcD6JLVf3aE+2d2rsihIJN/YKW2uvLZszCO9GbBpRsxD9MiMdW9xHIto
	 l+mKWOFye4nvj9J2jf6sHerkFK3Tc7pAib3xSzbw/s3HOHhVymJSKp2ne6WB00YAgdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=0LfzfEFh;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0728606A322
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 22:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0728606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=0LfzfEFh
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jh5wf2sqVz3yFF;
	Fri, 04 Dec 2026 23:37:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796423858;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VkIsOxkXWl4VdLbp7DHHtxPHLmxUuBK0EofKJpfW9WY=;
	b=0LfzfEFhu0xvUjo+DBBcmsXlL+Q1jziK6J5cV4HRdDH6ZAFPV4VpiZQuBBXFvFbhIIUXY9
	H/BN4ONTM8vsGZIyQhnU6uhkEt0Jpjf+NiwZx2uXswAtla2flpl+szCe8aD7X8nQERQGmk
	G9R50BBnbjhcHqbvRTTK32X64qUVvRZsNqt2Iayg6E17Y2bhAwDH+Rk6cACRgBEZco4j3M
	sKd9e0FsQ6S3UD2jF0znuxaxvgR8c0xBhOjbUe5ptX7q/eILzbXbkpnWqiwpDPRlVNegs6
	ex/Fj0xbZDi1lfSbq8x3WDL4UDzuPIGM8LoHMSgfYmzAUobdw8FOHHh2K2mtCw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Steffen Klassert <steffen.klassert@secunet.com>
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	"David S. Miller" <davem@davemloft.net>,
	Wang Jinchao <wangjinchao@xfusion.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2 2/2] crypto: tcrypt - Wrap the driver name in the pcrypt speed example
Date: Fri,  4 Dec 2026 23:37:33 +0100
Message-ID: <20261204223734.4111964-3-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204223734.4111964-1-antonio@mandelbit.com>
References: <20261204223734.4111964-1-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jh5wf2sqVz3yFF

pcrypt now refuses a generic inner algorithm name, so the example setup
in tcrypt_speed_compare.py no longer creates a pcrypt instance and the
benchmark silently measures rfc4106(gcm(aes)) without pcrypt.

Look up the driver name of rfc4106(gcm(aes)) and wrap that instead.

Cc: Wang Jinchao <wangjinchao@xfusion.com>
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
 tools/crypto/tcrypt/tcrypt_speed_compare.py | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/tools/crypto/tcrypt/tcrypt_speed_compare.py b/tools/crypto/tcrypt/tcrypt_speed_compare.py
index f3f5783cdc06..2accb80bab01 100755
--- a/tools/crypto/tcrypt/tcrypt_speed_compare.py
+++ b/tools/crypto/tcrypt/tcrypt_speed_compare.py
@@ -27,17 +27,26 @@ sec=0
 num_mb=8
 mode=211
 
+# pcrypt must be given the driver name of the algorithm it wraps
+setup_pcrypt() {
+	modprobe tcrypt alg="rfc4106(gcm(aes))" type=3
+	drv=$(awk -F': ' '/^name/ { n = $2 } /^driver/ { d = $2 }
+		/^priority/ && n == "rfc4106(gcm(aes))" && d !~ /^pcrypt/ &&
+		$2 + 0 > p { p = $2 + 0; best = d } END { print best }' /proc/crypto)
+	modprobe tcrypt alg="pcrypt($drv)" type=3
+}
+
 # base speed test
 lsmod | grep pcrypt && modprobe -r pcrypt
 dmesg -C
-modprobe tcrypt alg="pcrypt(rfc4106(gcm(aes)))" type=3
+setup_pcrypt
 modprobe tcrypt mode=${mode} sec=${sec} num_mb=${num_mb}
 dmesg > ${seq_num}_base_dmesg.log
 
 # new speed test
 lsmod | grep pcrypt && modprobe -r pcrypt
 dmesg -C
-modprobe tcrypt alg="pcrypt(rfc4106(gcm(aes)))" type=3
+setup_pcrypt
 modprobe tcrypt mode=${mode} sec=${sec} num_mb=${num_mb}
 dmesg > ${seq_num}_new_dmesg.log
 lsmod | grep pcrypt && modprobe -r pcrypt
-- 
2.56.1

